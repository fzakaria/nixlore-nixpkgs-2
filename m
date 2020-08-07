From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Fri, 07 Aug 2020 06:21:26 +0000
Message-ID: <94804.rc466844100@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466597646@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466597646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466844100
X-GitHub-Login: roberth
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

It currently depends on dotfiles to configure automatic S3 push for example, so the default home `/var/empty` wouldn't work. Disallowed or transient dotfiles are normally the benefit I suppose. Is there another benefit that could offset the migration that will be required for current installations?
