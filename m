From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: add darwin support
Date: Wed, 04 Jan 2023 15:11:16 +0000
Message-ID: <208752.rc1061584228@nixpkgs.nixlore.dev>
In-Reply-To: <208752.patch.6d934670db8a@nixpkgs.nixlore.dev>
References: <208752@nixpkgs.nixlore.dev> <208752.patch.6d934670db8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208752#discussion_r1061584228
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -1,29 +1,51 @@
> [...]
> +      platforms = [ "x86_64-linux" "x86_64-darwin" ];
> +  };
> 
> -  buildInputs = [ qtbase qtsvg qtdeclarative qtxmlpatterns qtwebsockets qtx11extras ]
> -    ++ lib.optionals stdenv.isLinux [ qtwayland ];
> +  linux = stdenv.mkDerivation {
> +    inherit pname version src meta;
> +    nativeBuildInputs = [ qmake qttools qtbase qtsvg qtdeclarative qtxmlpatterns qtwebsockets qtx11extras qtwayland ];

I guess most of them should go to `buildInputs`.
