From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Tue, 23 Aug 2022 18:29:11 +0000
Message-ID: <161278.rc952980955@nixpkgs.nixlore.dev>
In-Reply-To: <161278.rc952972616@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.rc952972616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r952980955
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      cp ${os-release} $out/etc/os-release
> +
> +      # units **must** be copied to /etc/systemd/system/
> +      ${lib.forEach units (u: "cp ${u} $out/etc/systemd/system/${u.name};")}
> +
> +      #for symlink in {symlinks}; do
> +      #  cp $ $out/etc/systemd/system/
> +      #done

that needs to be implemented, I was looking for a more elegant solution than the one in `nixos/lib/make-system-tarball.nix` and friends, but I guess I'll just copy/paste it now.
