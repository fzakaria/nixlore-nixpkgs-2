From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdrview: unstable-2020-12-22 -> unstable-2021-05-30
Date: Wed, 18 Aug 2021 21:28:44 +0000
Message-ID: <134663.rc691617027@nixpkgs.nixlore.dev>
In-Reply-To: <134663.patch.f87242983d1b@nixpkgs.nixlore.dev>
References: <134663@nixpkgs.nixlore.dev> <134663.patch.f87242983d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134663#discussion_r691617027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rdrview/default.nix b/pkgs/tools/networking/rdrview/default.nix
> @@ -2,21 +2,25 @@
> [...]
>    };
>  
>    buildInputs = [ libxml2 curl libseccomp ];
>  
>    installPhase = ''
>      install -Dm755 rdrview -t $out/bin
> +    mkdir -p $out/share/man/man1
> +    gzip -c rdrview.1 > $out/share/man/man1/rdrview.1.gz

Compression is done automatically and please use installManPage.
