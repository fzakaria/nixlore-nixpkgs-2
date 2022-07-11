From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boron: init at 2.0.8
Date: Mon, 11 Jul 2022 16:48:15 +0000
Message-ID: <180865.rc918149774@nixpkgs.nixlore.dev>
In-Reply-To: <180865.patch.a8b27f7fd36d@nixpkgs.nixlore.dev>
References: <180865@nixpkgs.nixlore.dev> <180865.patch.a8b27f7fd36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180865#discussion_r918149774
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/boron/default.nix b/pkgs/development/interpreters/boron/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  buildInputs = [
> +    zlib
> +  ];
> +
> +  postInstall = ''
> +    ln -s libboron.so.2 $out/lib/libboron.so
> +  '';

It's better to specify install targets, like `installTargets = "install install-dev";`.
