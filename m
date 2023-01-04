From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Wed, 04 Jan 2023 13:04:45 +0000
Message-ID: <208023.rc1061462322@nixpkgs.nixlore.dev>
In-Reply-To: <208023.rc1057919668@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev> <208023.rc1057919668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#discussion_r1061462322
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uni-curses/default.nix b/pkgs/development/python-modules/uni-curses/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = [ ncurses ];
> +  propagatedBuildInputs = [ x256 ];
> +
> +  postPatch = ''
> +    substituteInPlace './unicurses/__init__.py' \
> +      --replace "find_library('ncursesw')" '"${ncurses}/lib/libncursesw.so.6"' \
> +      --replace "find_library('panelw')" '"${ncurses}/lib/libpanelw.so.6"'
> +  '';

> Necessary because ctypes.util.find_library does not find the ncurses libraries.

There seems to be a precedent for doing this [in other packages](https://github.com/NixOS/nixpkgs/blob/7deab23a756905fcbcc6fb13e7a27b0c0f3acdbf/pkgs/development/python-modules/pyzbar/default.nix#L26) so it should be fine, but please move this comment in to the code so it is easier to find.
