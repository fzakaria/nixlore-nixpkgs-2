From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minipro: init at 0.5
Date: Wed, 05 May 2021 21:24:15 +0000
Message-ID: <121766.rc626906708@nixpkgs.nixlore.dev>
In-Reply-To: <121766.rc626906125@nixpkgs.nixlore.dev>
References: <121766@nixpkgs.nixlore.dev> <121766.rc626906125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121766#discussion_r626906708
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/minipro/default.nix b/pkgs/tools/misc/minipro/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "minipro";
> +    rev = version;
> +    sha256 = "sha256-Hyj2LyY7W8opjigH+QLHHbDyelC0LMgGgdN+u3nNoJc=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config which ];
> +  buildInputs = [ libusb1 ];
> +  makeFlags = [ "DESTDIR=$(out)" "PREFIX=" "CC=cc" ];

by coincidence I made another derivation at the same time and I found:
https://github.com/NixOS/nixpkgs/pull/121836/files#diff-474178633c840f49ad63ac5037ec42ac6053ce906ad33b93f7a922aa21e6b327R21

to work pretty nicely.
