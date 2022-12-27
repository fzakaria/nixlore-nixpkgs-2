From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Tue, 27 Dec 2022 21:19:17 +0000
Message-ID: <208023.rc1057919668@nixpkgs.nixlore.dev>
In-Reply-To: <208023@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#discussion_r1057919668
X-GitHub-Login: michaelBelsanti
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

Necessary because `ctypes.util.find_library` does not find the ncurses libraries. I couldn't find a cleaner fix, but if there is one, I'll modify it.
