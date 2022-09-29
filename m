From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxgtk32: init at 3.2.1
Date: Thu, 29 Sep 2022 09:47:59 +0000
Message-ID: <191729.rc983321530@nixpkgs.nixlore.dev>
In-Reply-To: <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
References: <191729@nixpkgs.nixlore.dev> <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191729#discussion_r983321530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
> @@ -0,0 +1,170 @@
> [...]
> +    libXxf86vm
> +    xorgproto
> +  ]
> +  ++ lib.optional withMesa libGLU
> +  ++ lib.optional (withWebKit && stdenv.isLinux) webkitgtk
> +  ++ lib.optional (withWebKit && stdenv.isDarwin) WebKit
> +  ++ lib.optionals stdenv.isDarwin [
> +    setfile

```suggestion
    expat
    setfile
```

```
configure: WARNING: system expat library not found, will use built-in instead
checking whether expat.h file exists... no
configure: error: 
    Configured to use built-in expat library, but the required file
    ./src/expat/expat/lib/expat.h couldn't be found.
    You might need to run:
        git submodule update --init src/expat
    to fix this.
```
