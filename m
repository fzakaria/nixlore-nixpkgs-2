From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: add darwin support
Date: Sun, 08 Jan 2023 15:23:36 +0000
Message-ID: <208752.rc1064160581@nixpkgs.nixlore.dev>
In-Reply-To: <208752.rc1064136722@nixpkgs.nixlore.dev>
References: <208752@nixpkgs.nixlore.dev> <208752.rc1064136722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208752#discussion_r1064160581
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -1,29 +1,69 @@
> [...]
> -  nativeBuildInputs = [ qmake qttools ];
> +  dontWrapQtApps = true;
> 
> -  buildInputs = [ qtbase qtsvg qtdeclarative qtxmlpatterns qtwebsockets qtx11extras ]
> -    ++ lib.optionals stdenv.isLinux [ qtwayland ];
> +  preFixup = ''
> +      wrapQtApp "$out/bin/${appname}"
> +  '';

@wegank No, this is needed anyways.
Does it build on darwin?
