From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Thu, 22 Sep 2022 18:25:31 +0000
Message-ID: <161278.rc977964378@nixpkgs.nixlore.dev>
In-Reply-To: <161278.rc959434193@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.rc959434193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r977964378
X-GitHub-Login: gdamjan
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

> inlining the Nix code is not doing bash stuff right?

I did not understand this comment, maybe add a code suggestion?
