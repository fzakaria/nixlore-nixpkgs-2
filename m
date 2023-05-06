From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: build node dependencies with nodejs_18
Date: Sat, 06 May 2023 13:29:37 +0000
Message-ID: <230188.rc1186698030@nixpkgs.nixlore.dev>
In-Reply-To: <230188.rc1186694941@nixpkgs.nixlore.dev>
References: <230188@nixpkgs.nixlore.dev> <230188.rc1186694941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230188#discussion_r1186698030
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
> @@ -6,7 +6,9 @@ let
>    nodeDependencies = (import ./node-composition.nix {
>      inherit pkgs nodejs;
>      inherit (stdenv.hostPlatform) system;
> -  }).nodeDependencies;
> +  }).nodeDependencies.override {
> +    buildInputs = with pkgs; [ pkgconfig pixman cairo pango ];

`nixpkgs-review pr 230188` output:
```
error: undefined variable 'pkgconfig'

       at /home/teutat3s/.cache/nixpkgs-review/pr-230188/nixpkgs/pkgs/tools/misc/ntfy-sh/default.nix:10:32:

            9|   }).nodeDependencies.override {
           10|     buildInputs = with pkgs; [ pkgconfig pixman cairo pango ];
             |                                ^
           11|   };
(use '--show-trace' to show detailed location information)
```
