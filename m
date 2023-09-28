From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kindletool: init at 1.6.5
Date: Thu, 28 Sep 2023 12:54:56 +0000
Message-ID: <257403.rc1340105590@nixpkgs.nixlore.dev>
In-Reply-To: <257403.patch.e935a415da08@nixpkgs.nixlore.dev>
References: <257403@nixpkgs.nixlore.dev> <257403.patch.e935a415da08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257403#discussion_r1340105590
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kindletool/package.nix b/pkgs/by-name/ki/kindletool/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "KindleTool";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-Io+tfwgRAPEx+TQKZLBGrrHGAVS6ndgOOh+KlBh4t2U=";
> +  };
> +
> +  patchPhase = ''
> +    substituteInPlace KindleTool/Makefile \
> +      --replace "DESTDIR?=/usr/local" "DESTDIR?=$out"

Can't we set this somehow without using substitute? Maybe `env.DESTDIR` or in `cmakeFlags`?

Besides that, I think this is good to go.
