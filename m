From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sat, 04 Mar 2023 19:04:31 +0000
Message-ID: <218331.rc1125515722@nixpkgs.nixlore.dev>
In-Reply-To: <218331.rc1125511282@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.rc1125511282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1125515722
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -107,6 +102,8 @@ let
>              # the fake derivations are used for filtering of hyphenation patterns and formats
>            else {
>              inherit pname version;
> +            outPath = "FAKE-PKG-${pname}-${version}"; # required by resolveDeps

Good point. It is quite possible that replacing
```nix
makeSet = pkgs: { key = (builtins.head pkgs).outPath; inherit pkgs; }
```
with
```nix
makeSet = pkgs: { key = (builtins.head pkgs).outPath or (builtins.head pkgs); inherit pkgs; }
```
is sufficient already. I am not familiar with the internals of `genericClosure`, but I will try and if it works I'll make the change. Maybe a straight `builtins.head pkgs` is enough as it is, actually.

(I suspect I used `outPath` because ages ago I noticed `genericClosure` being considerably faster in a similar setting.)
