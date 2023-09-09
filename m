From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotify: refactor, use nix-update
Date: Sat, 09 Sep 2023 14:26:29 +0000
Message-ID: <253605.rc1320577741@nixpkgs.nixlore.dev>
In-Reply-To: <253605.rc1320558830@nixpkgs.nixlore.dev>
References: <253605@nixpkgs.nixlore.dev> <253605.rc1320558830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253605#discussion_r1320577741
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotify/default.nix b/pkgs/servers/gotify/default.nix
> @@ -35,11 +36,14 @@ buildGoModule rec {
>    ui = callPackage ./ui.nix { };
>  
>    preBuild = ''
> -    cp -r ${ui}/libexec/gotify-ui/deps/gotify-ui/build ui/build && go run hack/packr/packr.go
> +    if [ -n "$ui" ]; then

I added a comment:

> to make the preBuild a no-op inside the goModules fixed-output derivation, where it would fail
