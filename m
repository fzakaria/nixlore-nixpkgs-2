From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcms2: 2.13.1 -> 2.14
Date: Wed, 11 Jan 2023 23:29:46 +0000
Message-ID: <208291.rc1067563099@nixpkgs.nixlore.dev>
In-Reply-To: <208291.patch.b4fd6c48c027@nixpkgs.nixlore.dev>
References: <208291@nixpkgs.nixlore.dev> <208291.patch.b4fd6c48c027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208291#discussion_r1067563099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lcms2/default.nix b/pkgs/development/libraries/lcms2/default.nix
> @@ -1,24 +1,32 @@
> [...]
> +    rev = "lcms${version}";
> +    sha256 = "sha256-E4D25wRUPNvcaCR9Hx72Hfsb3sc7P5yb8EgfExFxZFg=";
> +  };
> +
>    propagatedBuildInputs = [ libtiff libjpeg zlib ];
>  
>    # See https://trac.macports.org/ticket/60656
>    LDFLAGS = if stdenv.hostPlatform.isDarwin then "-Wl,-w" else null;

```suggestion
  LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-Wl,-w";
```
