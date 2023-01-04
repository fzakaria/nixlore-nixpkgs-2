From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: add darwin support
Date: Wed, 04 Jan 2023 20:20:36 +0000
Message-ID: <208752.rc1061852230@nixpkgs.nixlore.dev>
In-Reply-To: <208752.rc1061584228@nixpkgs.nixlore.dev>
References: <208752@nixpkgs.nixlore.dev> <208752.rc1061584228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208752#discussion_r1061852230
X-GitHub-Login: totoroot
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

You're right. I took a look at some other Qt packages and fixed a few issues in 4ccfb32.
QOwnNotes was the first package I added to nixpkgs and I hadn't changed much since.
