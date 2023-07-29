From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,ungoogled-chromium: fix ofborg maintainer pings
Date: Sat, 29 Jul 2023 16:27:35 +0000
Message-ID: <245762.rc1278320632@nixpkgs.nixlore.dev>
In-Reply-To: <245762.patch.68c59791fb66@nixpkgs.nixlore.dev>
References: <245762@nixpkgs.nixlore.dev> <245762.patch.68c59791fb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245762#discussion_r1278320632
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -374,7 +374,12 @@ let
> [...]
>      };
> -  };
> +  }
> +  # overwrite `version` with the exact same `version` from the same source,
> +  # except it internally points to `upstream-info.nix` for
> +  # `builtins.unsafeGetAttrPos`, which is used by ofborg to decide
> +  # which maintainers need to be pinged.
> +  // builtins.removeAttrs upstream-info (builtins.filter (e: e != "version") (builtins.attrNames upstream-info));

Note: It's a bit unfortunate that this hack is required (twice) but I guess it should be fine.
