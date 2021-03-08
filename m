From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trealla: init at 1.7.65
Date: Mon, 08 Mar 2021 07:01:38 +0000
Message-ID: <115380.rc589206662@nixpkgs.nixlore.dev>
In-Reply-To: <115380.patch.ca4e35218e31@nixpkgs.nixlore.dev>
References: <115380@nixpkgs.nixlore.dev> <115380.patch.ca4e35218e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115380#discussion_r589206662
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/trealla/default.nix b/pkgs/development/interpreters/trealla/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace '-I/usr/local/include' "" \
> +      --replace '-I/usr/local/lib' ""
> +  '';
> +
> +  makeFlags = [ "GIT_VERSION=\"v${version}\"" ] ++ lib.optional stdenv.isDarwin "NOLDLIBS=1";

Are you sure that this "setting" of `GIT_VERSION` does what you expect from it?
