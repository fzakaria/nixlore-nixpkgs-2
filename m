From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: use recursive FOD to make nix unpack bootstrap sources
Date: Sun, 02 Jul 2023 13:27:17 +0000
Message-ID: <241001.rc1249526796@nixpkgs.nixlore.dev>
In-Reply-To: <241001.patch.c69282508c87@nixpkgs.nixlore.dev>
References: <241001@nixpkgs.nixlore.dev> <241001.patch.c69282508c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241001#discussion_r1249526796
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
> @@ -85,22 +85,13 @@ rec {
>        #
>        # Neither your store nor your substituters seems to have:
>        #
> -      #  ${name}.nar.xz
> +      #  /nix/store/________________________________-${name}

Let's use `builtins.placeholder`, we know the path!
