From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fishnet: init
Date: Tue, 07 Oct 2025 11:01:52 +0000
Message-ID: <209181.rc2410243903@nixpkgs.nixlore.dev>
In-Reply-To: <209181.patch.280d14369c26@nixpkgs.nixlore.dev>
References: <209181@nixpkgs.nixlore.dev> <209181.patch.280d14369c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209181#discussion_r2410243903
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fishnet.nix b/nixos/modules/services/misc/fishnet.nix
> @@ -0,0 +1,141 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.fishnet = {
> +      description = "Fishnet client";
> +
> +      serviceConfig =
> +        let
> +          stateDirectory = "fishnet";
> +        in

I feel like this should be customizable, including the /var/lib prefix
