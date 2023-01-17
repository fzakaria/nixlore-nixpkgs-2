From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-anthy: init at 5.0.13
Date: Tue, 17 Jan 2023 12:15:20 +0000
Message-ID: <209638.rc1072134966@nixpkgs.nixlore.dev>
In-Reply-To: <209638.patch.2e7c15c76fbd@nixpkgs.nixlore.dev>
References: <209638@nixpkgs.nixlore.dev> <209638.patch.2e7c15c76fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209638#discussion_r1072134966
X-GitHub-Login: Vonfry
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

Is this replacement really necessary? I cannot find anything related in cmake_install.cmake. 

Without this, it can be built for me and 日本語 can be input.
