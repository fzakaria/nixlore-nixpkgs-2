From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deepin(artwork): init at 20.8
Date: Sat, 28 Jan 2023 03:17:35 +0000
Message-ID: <212905.rc1089608572@nixpkgs.nixlore.dev>
In-Reply-To: <212905.rc1088968043@nixpkgs.nixlore.dev>
References: <212905@nixpkgs.nixlore.dev> <212905.rc1088968043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212905#discussion_r1089608572
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/artwork/dde-account-faces/default.nix b/pkgs/desktops/deepin/artwork/dde-account-faces/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  # It should be installed to /var，but this can't be done directly on nixos, so move to $out/share
> +  # we need patch dde-control-center / dde-daemon also
> +  makeFlags = [
> +    "DESTDIR=$(out)/share"
> +    "PREFIX=/"
> +  ];

The `C` directive of `tmpfiles.d` can be used to copy the contents only if the destination directory is empty. Effectively initializing `/var/lib/AccountsService/icons/` with a default set of contents, while keeping the directory writable.
