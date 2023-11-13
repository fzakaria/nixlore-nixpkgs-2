From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Mon, 13 Nov 2023 18:17:28 +0000
Message-ID: <233648.rc1391499311@nixpkgs.nixlore.dev>
In-Reply-To: <233648.rc1390618018@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.rc1390618018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1391499311
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -0,0 +1,211 @@
> [...]
> +      default = false;
> +    };
> +
> +    settings = mkOption {
> +      description = lib.mdDoc ''
> +        Configuration for slskd, see
> +        [available options](https://github.com/slskd/slskd/blob/master/docs/config.md)
> +        `APP_DIR` is set to /var/lib/slskd, where default download & incomplete directories,

Cool. Oh, right, APP_DIR is an environment variable [read by slskd](https://github.com/slskd/slskd/blob/master/docs/config.md#application-directory-configuration), but it's hardcoded, not "variabilized", in the nix module.

It's nice to express your thoughts before making a PR, thanks. If you *PR* and want to add yourself to the maintainers list, you're welcome to do so.
