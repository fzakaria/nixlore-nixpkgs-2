From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-anthy: init at 5.0.13
Date: Tue, 17 Jan 2023 18:35:32 +0000
Message-ID: <209638.rc1072646478@nixpkgs.nixlore.dev>
In-Reply-To: <209638.rc1072134966@nixpkgs.nixlore.dev>
References: <209638@nixpkgs.nixlore.dev> <209638.rc1072134966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209638#discussion_r1072646478
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake extra-cmake-modules pkg-config ];
> +  buildInputs = [ fcitx5 anthy gettext ];
> +
> +  preInstall = ''
> +    substituteInPlace src/cmake_install.cmake \
> +      --replace ${fcitx5} $out

It builds and works just fine both with and without it for me. It was there to begin with because I was initially basing this on [the derivation of fcitx-anthy](https://github.com/NixOS/nixpkgs/blob/2f9fd351ec37f5d479556cd48be4ca340da59b8f/pkgs/tools/inputmethods/fcitx-engines/fcitx-anthy/default.nix#L15-L18) which does the replacement for some reason.
