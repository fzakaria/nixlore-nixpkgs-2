From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 22:51:29 +0000
Message-ID: <94804.rc466727142@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466597646@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466597646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466727142
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
> @@ -0,0 +1,211 @@
> [...]
> +        If you set this to false, please keep up with the change log.
> +      '';
> +    };
> +    baseDirectory = mkOption {
> +      type = types.path;
> +      default = "/var/lib/hercules-ci-agent";
> +      description = "State directory (secrets, work directory, etc) for agent";
> +    };

Hmm, I wasn't specific here - if this were using `DynamicUser` (which it can't, due to suid support), We could just have defaulted the state directory to this location.

It's probably still beneficial to distinguish between the home directory of the user running the service (which could be somewhere else than `/var/lib/buildkite-agent`), and state files (which should always live in `/var/lib/$serviceName`.
