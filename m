From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 11 Apr 2021 13:43:08 +0000
Message-ID: <119110.rc611190795@nixpkgs.nixlore.dev>
In-Reply-To: <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611190795
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,357 @@
> [...]
> +      serviceConfig = {
> +        Type = "oneshot";
> +        WorkingDirectory = cfg.package;
> +        # User and group
> +        User = "postgres";
> +        Group = "postgres";
> +        # Sandboxing
> +        RestrictAddressFamilies = [ "~AF_INET" "~AF_INET6" "~AF_NETLINK" "~AF_PACKET" ];

why not just AF_UNIX?
