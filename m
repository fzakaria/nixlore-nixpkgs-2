From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkvm: init at ...
Date: Sun, 03 Jan 2021 07:22:48 +0000
Message-ID: <108288.rc550967673@nixpkgs.nixlore.dev>
In-Reply-To: <108288.rc550967555@nixpkgs.nixlore.dev>
References: <108288@nixpkgs.nixlore.dev> <108288.rc550967555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108288#discussion_r550967673
X-GitHub-Login: colemickens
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

Hi @SuperSandro2000, thanks for looking so fast. I've left this as a draft as someones helping me in IRC. I plan to file bugs upstream, wait for them, something before marking this as ready. Or at least writing this in a slightly more readable way at least.
