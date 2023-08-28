From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: bake wireguard-go in PATH on Darwin
Date: Mon, 28 Aug 2023 16:58:07 +0000
Message-ID: <251911.rc1307683498@nixpkgs.nixlore.dev>
In-Reply-To: <251911.rc1306967925@nixpkgs.nixlore.dev>
References: <251911@nixpkgs.nixlore.dev> <251911.rc1306967925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251911#discussion_r1307683498
X-GitHub-Login: hraban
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

@Ma27  thank you! I will add a isDarwin guard

@SuperSandro2000 it is indeed a darwin dependency. Or at least: wireguard fails on my (Darwin) machine without it, with an explicit error about missing this binary.
