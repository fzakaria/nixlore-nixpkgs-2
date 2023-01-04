From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Wed, 04 Jan 2023 18:07:59 +0000
Message-ID: <208023.rc1061756798@nixpkgs.nixlore.dev>
In-Reply-To: <208023@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#discussion_r1061756798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uni-curses/default.nix b/pkgs/development/python-modules/uni-curses/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = [ x256 ];
> +
> +  postPatch = ''
> +    substituteInPlace './unicurses/__init__.py' \
> +      --replace "find_library('ncursesw')" '"${ncurses}/lib/libncursesw.so.6"' \
> +      --replace "find_library('panelw')" '"${ncurses}/lib/libpanelw.so.6"'
> +  '';
> +

Are there tests? If not add doCheck = false with a short comment.
