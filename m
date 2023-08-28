From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: bake wireguard-go in PATH on Darwin
Date: Mon, 28 Aug 2023 12:13:54 +0000
Message-ID: <251911.rc1307346147@nixpkgs.nixlore.dev>
In-Reply-To: <251911.rc1306967925@nixpkgs.nixlore.dev>
References: <251911@nixpkgs.nixlore.dev> <251911.rc1306967925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251911#discussion_r1307346147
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

Not entirely sure, but it doesn't make any sense for us to ship it on Linux considering that our default kernel is 6.1 which means that the kernel module for wireguard exists in there and wg-quick only falls back to wireguard-go if the module doesn't exist.
