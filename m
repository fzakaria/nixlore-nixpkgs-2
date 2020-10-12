From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofer: init at 2.30b
Date: Mon, 12 Oct 2020 14:09:42 +0000
Message-ID: <100171.rc503322255@nixpkgs.nixlore.dev>
In-Reply-To: <100171@nixpkgs.nixlore.dev>
References: <100171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100171#discussion_r503322255
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gofer/default.nix b/pkgs/development/compilers/gofer/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  makeFlags = [ "CFLAGS=-O2" ];
> +
> +  patchPhase = ''
> +    substituteInPlace prelude.h --replace 'malloc.h' 'stdlib.h'
> +  '';
> +
> +  installPhase = ''

I would suggest:
```nix
  installPhase = ''
    install -Dm755 gofc goferc -t $out/bin
  '';
