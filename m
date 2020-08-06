From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 22:44:39 +0000
Message-ID: <94804.rc466724842@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466597354@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466597354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466724842
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
> @@ -0,0 +1,211 @@
> [...]
> +  inherit (lib) mkOption mkIf types filterAttrs literalExample;
> +
> +  cfg =
> +    config.services.hercules-ci-agent;
> +
> +  format = pkgs.formats.toml {};
> +
> +  checkNix =

Hmmh, this code also depends on unreleased versions. Contrary to `nixUnstable`, you build your own version on-the-fly here, which is even less risky for sudden build failure.

I'd assume Nix 2.4 will be released before 19.10 - mind just recommending `nixUnstable` in an evaluation failure/warning (depending on how required it is) here if `!(lib.versionAtLeast (lib.getVersion config.nix.package))`?
