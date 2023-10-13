From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: bake wireguard-go in PATH on Darwin
Date: Fri, 13 Oct 2023 21:33:05 +0000
Message-ID: <251911.rc1358867695@nixpkgs.nixlore.dev>
In-Reply-To: <251911.rc1306967925@nixpkgs.nixlore.dev>
References: <251911@nixpkgs.nixlore.dev> <251911.rc1306967925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251911#discussion_r1358867695
X-GitHub-Login: wegank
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

It turns out that the revert button on that PR isn't clickable, so doing the equivalent without rebuilds on Linux in this PR.
