From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.generators.toGitINI hangs on derivations
Date: Sat, 11 Sep 2021 23:15:39 +0000
Message-ID: <137390.c917499908@nixpkgs.nixlore.dev>
In-Reply-To: <137390@nixpkgs.nixlore.dev>
References: <137390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137390#issuecomment-917499908
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have run into a very strange issue. I thought that the following patch should be all that is required to fix this: 
```patch
  diff --git a/lib/generators.nix b/lib/generators.nix
  index bcb0f371a9b..5f8fbba8902 100644
  --- a/lib/generators.nix
  +++ b/lib/generators.nix
  @@ -169,7 +169,7 @@ rec {
         # converts { a.b.c = 5; } to { "a.b".c = 5; } for toINI
         gitFlattenAttrs = let
           recurse = path: value:
  -          if isAttrs value then
  +          if isAttrs value && (value ? type && value.type != "derivation" || true) then
               lib.mapAttrsToList (name: value: recurse ([ name ] ++ path) value) value
             else if length path > 1 then {
               ${concatStringsSep "." (lib.reverseList (tail path))}.${head path} = value;
```
however even though I confirmed in repl that the conditional evaluates to false when passed `"${hello}", the codepath guarded by the conditional still seems to run anyway and fails with the following error:
```
nix-repl> lib.generators.toGitINI { foo = "${hello}"; }                                
error: value is a string with context while a set was expected

       at /home/nrd/git/github/NixOS/nixpkgs/lib/attrsets.nix:259:39:

          258|   mapAttrsToList = f: attrs:
          259|     map (name: f name attrs.${name}) (attrNames attrs);
             |                                       ^
          260|
```
to add to the confusion, if I push the value one level deeper then it works fine:
```
nix-repl> lib.generators.toGitINI { foo.bar = "${hello}"; }
"[foo]\n\tbar = /nix/store/bhv855cc7a44yz6r5pm4vga9qx66zw91-hello-2.10\n"
```
