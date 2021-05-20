From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge-beta: init at 91.0.864.27
Date: Thu, 20 May 2021 19:03:59 +0000
Message-ID: <123805.rc636393581@nixpkgs.nixlore.dev>
In-Reply-To: <123805.patch.b59cdb74404c@nixpkgs.nixlore.dev>
References: <123805@nixpkgs.nixlore.dev> <123805.patch.b59cdb74404c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123805#discussion_r636393581
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +    cp -a opt/* $out/share
> +    cp -a usr/share/* $out/share
> +
> +    # To fix --use-gl=egl:
> +    test -e $out/share/microsoft/$appname/libEGL.so
> +    ln -s libEGL.so $out/share/microsoft/$appname/libEGL.so.1
> +    test -e $out/share/microsoft/$appname/libGLESv2.so
> +    ln -s libGLESv2.so $out/share/microsoft/$appname/libGLESv2.so.2

are the test commands necessary anymore?
