From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Tue, 18 May 2021 01:28:22 +0000
Message-ID: <108055.rc633967745@nixpkgs.nixlore.dev>
In-Reply-To: <108055.patch.53ae1b27db83@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.patch.53ae1b27db83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r633967745
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = "Open ports in the firewall for Pi-hole FTL.";
> +    };
> +
> +    config = mkOption {

This doesn't seem right. This should probably be `types.lines`, and then the contents should be `pkgs.writeText`'d. Then you'd use the `L+` tmpfiles rule to link it into place.
