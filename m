From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxd-image-server: init at 0.0.4
Date: Wed, 03 Nov 2021 14:37:17 +0000
Message-ID: <144174.rc742006167@nixpkgs.nixlore.dev>
In-Reply-To: <144174.patch.0cecb3303a96@nixpkgs.nixlore.dev>
References: <144174@nixpkgs.nixlore.dev> <144174.patch.0cecb3303a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144174#discussion_r742006167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/lxd-image-server/default.nix b/pkgs/tools/virtualization/lxd-image-server/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    python-pidfile
> +  ];
> +
> +  makeWrapperArgs = [
> +    ''--prefix PATH ':' "${lib.makeBinPath [ openssl rsync ]}"''
> +  ];
> +
> +  doCheck = false;

Missing importsCheck.
