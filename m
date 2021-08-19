From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 19 Aug 2021 22:09:57 +0000
Message-ID: <106574.rc692519776@nixpkgs.nixlore.dev>
In-Reply-To: <106574.patch.076f6e2d9482@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.patch.076f6e2d9482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r692519776
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-zfs-image.nix b/nixos/lib/make-zfs-image.nix
> @@ -0,0 +1,340 @@
> [...]
> +
> +      echo copying toplevel
> +      time nix copy --no-check-sigs --to 'local?root=/mnt/' ${config.system.build.toplevel}
> +
> +      ${lib.optionalString includeChannel ''
> +        echo copying channels
> +        time nix copy --no-check-sigs --to 'local?root=/mnt/' ${channelSources}
> +      ''}

This is using `nix copy`, `this program is EXPERIMENTAL and subject to change.`.
