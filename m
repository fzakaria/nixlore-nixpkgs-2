From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Sat, 10 Oct 2020 02:09:27 +0000
Message-ID: <100085.rc502732942@nixpkgs.nixlore.dev>
In-Reply-To: <100085.rc502666970@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev> <100085.rc502666970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#discussion_r502732942
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/miranda/default.nix b/pkgs/development/compilers/miranda/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  makeFlags = [ "CFLAGS=-O2" ];
> +
> +  buildFlags = [ "cleanup" "all" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

Looks like we would also need to create those directories in `preInstall`.
