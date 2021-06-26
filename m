From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 18:46:01 +0000
Message-ID: <128189.rc659210812@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659192165@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659192165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659210812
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

NATS JetStream can use file storage to store messages in it's distributed streams. I thought a user account is needed for the systemd unit in this case, since it needs a stable uid between restarts. Or can this also be done with `DynamicUser`?
