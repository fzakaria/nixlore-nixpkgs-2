From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkbashisms: 2.0.0.2 -> 2.21.1
Date: Sat, 17 Apr 2021 21:52:27 +0000
Message-ID: <119754.rc615308526@nixpkgs.nixlore.dev>
In-Reply-To: <119754.patch.785ba85deb67@nixpkgs.nixlore.dev>
References: <119754@nixpkgs.nixlore.dev> <119754.patch.785ba85deb67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119754#discussion_r615308526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/checkbashisms/default.nix b/pkgs/development/tools/misc/checkbashisms/default.nix
> @@ -1,20 +1,25 @@
> [...]
> +    substituteInPlace ./scripts/checkbashisms.pl \
> +      --replace '###VERSION###' "$version"
> +  '';
>    installPhase = ''
> -    install -D -m755 $src $out/bin/checkbashisms
> +    mkdir -p $out/{bin,share/man/man1,share/bash-completion/completions}
> +    install -m755 ./scripts/$pname.pl $out/bin/$pname
> +    install -m644 ./scripts/$pname.1 $out/share/man/man1

Please use installManPage
