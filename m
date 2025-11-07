From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fishnet: init
Date: Fri, 07 Nov 2025 14:00:44 +0000
Message-ID: <209181.rc2503701921@nixpkgs.nixlore.dev>
In-Reply-To: <209181.rc2410243903@nixpkgs.nixlore.dev>
References: <209181@nixpkgs.nixlore.dev> <209181.rc2410243903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209181#discussion_r2503701921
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

You're right, grepping through the repo most of the modules seem to also hardcode their state dirs. Some do have options for changing it, but it's probably not necessary here.

I'd still probably hardcode it directly instead of using the `let` though, since it's pretty much guaranteed not to change and most other modules also just set it directly.
