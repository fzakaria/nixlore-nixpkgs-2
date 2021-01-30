From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-embedded: make gcc multi-lib (arm32 + thumb)
Date: Sat, 30 Jan 2021 20:42:23 +0000
Message-ID: <111321.rc567312128@nixpkgs.nixlore.dev>
In-Reply-To: <111321.patch.f053612885d5@nixpkgs.nixlore.dev>
References: <111321@nixpkgs.nixlore.dev> <111321.patch.f053612885d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111321#discussion_r567312128
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
> @@ -21,7 +21,7 @@
>  , isl ? null # optional, for the Graphite optimization framework.
>  , zlib ? null
>  , gnatboot ? null
> -, enableMultilib ? false
> +, enableMultilib ? stdenv.targetPlatform.gcc.enableMultilib or false

Can you do this in every GCC? here's the thing in my fish history which helps
```fish
begin
    set -l OLD 4.8;
    for NEW in 4.9 5 6 7 8 9 10;
        git diff --staged pkgs/development/compilers/gcc/$OLD/default.nix | sed "s_/""$OLD""/_/""$NEW""/_" | git apply -3;
        set OLD "$NEW";
    end
end
```
