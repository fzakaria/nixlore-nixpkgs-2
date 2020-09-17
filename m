From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Improve `generators.toPretty`
Date: Thu, 17 Sep 2020 16:32:20 +0000
Message-ID: <97133.c694352650@nixpkgs.nixlore.dev>
In-Reply-To: <97133@nixpkgs.nixlore.dev>
References: <97133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97133#issuecomment-694352650
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some changes:
- Multiline strings are printed correctly now
- Switch away from the δ and λ symbols for derivations and functions respectively
- Went back to the big `if else`. I don't think it's nicer, but it works out well for another change:
- To print `__functor`'s as functions
- Removed the `prefix` argument again. This can be achieved with `builtins.replaceStrings [ "\n" ] [ "\nprefix" ]` as well

I decided to not render single-element lists/attrs without newlines, because I fear this makes it more complicated to understand the output, as the indentation can't be used to see the nesting level anymore.

Here's a sample output for this Nix expression:
```nix
{
  value = {
  fun = lib.id;
  funargs = lib.types.submoduleWith;
  multiline = {
    multi = ''
      hello
      there!
    '';
    multi' = ''
      hello
      there!'';
    single = "hello there!";
  };
  pkg = pkgs.hello;
  single = { foo = [ { bar = [ null ]; } ]; };
}
```
Which renders as
```
{
  fun = <function>;
  funargs = <function, args: {modules, shorthandOnlyDefinesConfig?, specialArgs?}>;
  multiline = {
    multi = ''
      hello
      there!
    '';
    multi' = ''
      hello
      there!'';
    single = "hello there!";
  };
  pkg = <derivation /nix/store/2nnf3klixf4j2ih8x0zx4albfzlk74l9-hello-2.10.drv>;
  single = {
    foo = [
      {
        bar = [
          null
        ];
      }
    ];
  };
}
```
