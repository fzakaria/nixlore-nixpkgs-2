From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 19:38:32 +0000
Message-ID: <128189.rc659215691@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659192165@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659192165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659215691
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -0,0 +1,174 @@
> [...]
> +        description = "User account under which NATS runs.";
> +      };
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = "nats";
> +        description = "Group under which NATS runs.";
> +      };

I've implemented the `StateDirectory` but am wondering what the preferred approach is now: have a user/group created like currently done, or have `DynamicUser = true` and restrict the sysadmin to always put the `dataDir` in `/var/lib`? I'm nudging towards the former because that provides more flexilibity.
