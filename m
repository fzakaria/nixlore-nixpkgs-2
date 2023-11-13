From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Mon, 13 Nov 2023 10:17:04 +0000
Message-ID: <233648.rc1390909372@nixpkgs.nixlore.dev>
In-Reply-To: <233648.rc1390618018@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.rc1390618018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1390909372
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

As for `slskd` user, I preferred to do things incrementally, and let someone with particular needs like you make a new PR. I encourage you to do so :)

On my setup, which serves a lot of files, `APP_DIR/data` weights ~250 MB. I didn't think of which use cases would need this somewhere else, so I let this not configurable. However I encourage you to add more flexibility to the module.

I don't have time to address your issues in the following days. I will may be address them in ~10 days, but I'll welcome a PR instead.
