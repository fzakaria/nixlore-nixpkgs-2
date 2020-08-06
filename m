From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 21:54:13 +0000
Message-ID: <94804.rc466706972@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466597788@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466597788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466706972
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
> @@ -0,0 +1,211 @@
> [...]
> +      type = types.path;
> +      default = "/var/lib/hercules-ci-agent";
> +      description = "State directory (secrets, work directory, etc) for agent";
> +    };
> +    user = mkOption {
> +      description = "Unix system user that runs the agent service";
> +      type = types.str;
> +    };

This means I can't automatically turn of the user creation, but that seems to be the norm. Trying to do it results in infinite recursions.
