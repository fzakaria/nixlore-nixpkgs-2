From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Sun, 11 Apr 2021 23:49:32 +0000
Message-ID: <119038.rc611263972@nixpkgs.nixlore.dev>
In-Reply-To: <119038.rc611049089@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev> <119038.rc611049089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#discussion_r611263972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/common.nix b/pkgs/applications/blockchains/bisq-desktop/common.nix
> @@ -0,0 +1,41 @@
> [...]
> +  });
> +
> +  # We use a modified JDK package due to an issue with libcrypto.
> +  # See https://github.com/NixOS/nixpkgs/issues/73246
> +  jdk = openjdk11.overrideAttrs (oldAttrs: rec {
> +    buildInputs = lib.remove gnome2.gnome_vfs oldAttrs.buildInputs;
> +    NIX_LDFLAGS = builtins.replaceStrings [ "-lgnomevfs-2" ] [ "" ] oldAttrs.NIX_LDFLAGS;
> +  });

Yeah but this should be probably done globally do not build a different openjdk for this package.
