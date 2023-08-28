From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: bake wireguard-go in PATH on Darwin
Date: Mon, 28 Aug 2023 06:55:34 +0000
Message-ID: <251911.rc1306988171@nixpkgs.nixlore.dev>
In-Reply-To: <251911.rc1306967925@nixpkgs.nixlore.dev>
References: <251911@nixpkgs.nixlore.dev> <251911.rc1306967925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251911#discussion_r1306988171
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-tools/default.nix b/pkgs/tools/networking/wireguard-tools/default.nix
> @@ -35,18 +36,27 @@ stdenv.mkDerivation rec {
> [...]
> +  postFixup =
> +    let
> +      # Which firewall and resolvconf implementations to use should be
> +      # determined by the environment, we provide the "default" ones as
> +      # fallback.
> +      wrapProgramFlags = [
> +        ''--suffix PATH : ${lib.makeBinPath (
> +          [ wireguard-go ] ++

Definitely not on Linux, `wireguard-go` is a userspace implementation of WireGuard which isn't needed on Linux because there's a kernel module available for it (or even in Linux itself since 5.6)
