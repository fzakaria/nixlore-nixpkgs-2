From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fishnet: init
Date: Fri, 07 Nov 2025 13:08:54 +0000
Message-ID: <209181.rc2503454681@nixpkgs.nixlore.dev>
In-Reply-To: <209181.rc2410243903@nixpkgs.nixlore.dev>
References: <209181@nixpkgs.nixlore.dev> <209181.rc2410243903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209181#discussion_r2503454681
X-GitHub-Login: OlivierMarty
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

It's necessary in /var/lib if we want to leverage systemd managing the directory: https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=

I know some modules handle paths in or out of /var/lib/ differently, but this seems overkill here.
I can make the base name customizable though.

What do you think?
