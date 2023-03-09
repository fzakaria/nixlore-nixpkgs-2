From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 09 Mar 2023 13:25:45 +0000
Message-ID: <216245.rc1131029098@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1130714427@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1130714427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1131029098
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/default.nix b/pkgs/applications/system/howdy/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  nativeBuildInputs = [ bzip2 installShellFiles meson ninja pkg-config ];
> +  buildInputs = [ data.py fmt gettext inih libevdev pam ];
> +
> +  # build howdy_pam
> +  preConfigure = ''
> +    cd howdy/src/pam
> +    export DESTDIR=$out

I've added the comment. I may write up a meson.build file for the project in the future.
