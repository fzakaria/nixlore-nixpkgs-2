From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Wed, 31 Aug 2022 10:42:50 +0000
Message-ID: <161278.rc959434193@nixpkgs.nixlore.dev>
In-Reply-To: <161278.patch.499aebcf340f@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.patch.499aebcf340f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r959434193
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +        # empty files to mount over with host's version
> +        touch $out/etc/resolv.conf $out/etc/machine-id
> +
> +        # required for portable services
> +        cp ${os-release} $out/etc/os-release
> +      ''
> +      # units **must** be copied to /etc/systemd/system/
> +      + (lib.concatMapStringsSep "\n" (u: "cp ${u} $out/etc/systemd/system/${u.name};") units)

why not inlinining `${lib.concatMapStringsSep ...}` and not doing string concatenation?
