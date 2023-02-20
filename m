From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-camera: init at 1.4.8
Date: Mon, 20 Feb 2023 03:27:48 +0000
Message-ID: <216738.rc1111423108@nixpkgs.nixlore.dev>
In-Reply-To: <216738.patch.b21e6f2c5809@nixpkgs.nixlore.dev>
References: <216738@nixpkgs.nixlore.dev> <216738.patch.b21e6f2c5809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216738#discussion_r1111423108
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/apps/deepin-camera/default.nix b/pkgs/desktops/deepin/apps/deepin-camera/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "linuxdeepin";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-p2RCetx1lgLonXZaC3umE+nDgZnp64o3iR2MgQhbisM=";
> +  };
> +
> +  patches = [ ./let_libPath_read_LD_LIBRARY_PATH.diff ];

Ideally we should reuse the functionalities of the dynamic linker, e.g. `dlopen`. Can you provide more context about the use of `libPath` (like its call site) to see if a better solution is viable.
