From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Sat, 29 May 2021 00:53:21 +0000
Message-ID: <108055.rc641866865@nixpkgs.nixlore.dev>
In-Reply-To: <108055.patch.53ae1b27db83@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.patch.53ae1b27db83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r641866865
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,107 @@
> [...]
> +}:
> +
> +with lib;
> +
> +let
> +
> +  cfg = config.services.pihole-ftl;
> +  stateDir = "/etc/pihole";

🚨

When we start calling variables that point to `/etc` by `stateDir` in NixOS the red alert sirens start up. Generally people in the NixOS community aren't a fan of using configuration directories for state.

You have a problem, though. It appears this software is **very** stubborn when it comes to doing almost everything NixOS doesn't want software to do. Just take a look at [this](https://discourse.pi-hole.net/t/what-files-does-pi-hole-use/1684).

Can we use [RootDirectory](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RootDirectory=) to shoehorn this service into its own space?
