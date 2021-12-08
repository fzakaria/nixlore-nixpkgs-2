From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dave: init
Date: Wed, 08 Dec 2021 15:22:11 +0000
Message-ID: <149102.rc764965471@nixpkgs.nixlore.dev>
In-Reply-To: <149102.rc764494496@nixpkgs.nixlore.dev>
References: <149102@nixpkgs.nixlore.dev> <149102.rc764494496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149102#discussion_r764965471
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/dave.nix b/nixos/modules/services/network-filesystems/dave.nix
> @@ -0,0 +1,143 @@
> [...]
> +          serviceConfig = {
> +            ExecStart = "${pkgs.dave}/bin/dave";
> +            WorkingDirectory = workDir;
> +
> +            User = cfg.user;
> +            Group = cfg.group;
> +
> +            CapabilityBoundingSet = "";

Yes trial and error (the only suggestions come from systemd.exec(5)). I would be happy to contribute a service upstream, but it will be easier once/if some kind of `--config` argument is added.
