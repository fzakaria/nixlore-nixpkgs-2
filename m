From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkvm: init at ...
Date: Sun, 03 Jan 2021 07:21:16 +0000
Message-ID: <108288.rc550967555@nixpkgs.nixlore.dev>
In-Reply-To: <108288.patch.63d441d6689e@nixpkgs.nixlore.dev>
References: <108288@nixpkgs.nixlore.dev> <108288.patch.63d441d6689e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108288#discussion_r550967555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rkvm/default.nix b/pkgs/applications/misc/rkvm/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "ec404c69b38f7feff5103f898612734ee8d7ee95";
> +    sha256 = "sha256-YZXHbZ71EsSyAtTenQ4rgp1fJbatkk7BW4Cmr/RpyXc=";
> +  };
> +
> +  cargoSha256 = "sha256-1sxP74xt3DGCAhY6Dolaz2JB3Q6CTvtkgln08AMGmc0=";
> +
> +  postPatch = ''
> +    sed -i 's|.clang_arg("-I/usr/include/libevdev-1.0/")|.clang_arg("-I${libevdev}/include/libevdev-1.0").clang_arg("-I${linuxHeaders}/include")|g' ./input/build.rs

Maybe we should do a patch for this because this seems quite complex.
