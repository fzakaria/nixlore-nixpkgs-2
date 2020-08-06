From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 23:06:38 +0000
Message-ID: <94804.rc466732014@nixpkgs.nixlore.dev>
In-Reply-To: <94804.patch.346a1b0ec608@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.patch.346a1b0ec608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466732014
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
> @@ -0,0 +1,207 @@
> [...]
> +    };
> +
> +  patchedNix = lib.mkIf (!lib.versionAtLeast pkgs.nix.version "2.4.0") (
> +    if lib.versionAtLeast pkgs.nix.version "2.4pre"
> +    then lib.warn "Hercules CI Agent module will not patch 2.4 pre-release. Make sure it includes (equivalently) PR #3043, commit d048577909 or is no older than 2020-03-13." pkgs.nix
> +    else pkgs.nix.overrideAttrs (
> +      o: {
> +        patches = (o.patches or []) ++ [ ./issue-3398-path-info-cache-ttls-backport-2.3.patch ];

[If this stays](https://github.com/NixOS/nixpkgs/pull/94804/files#r466724842), it should be `fetchpatch`ed, instead of shipped inside nixpkgs.
