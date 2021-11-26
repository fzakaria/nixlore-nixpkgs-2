From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marp: update to 1.4.2
Date: Fri, 26 Nov 2021 14:03:10 +0000
Message-ID: <147311.rc757520855@nixpkgs.nixlore.dev>
In-Reply-To: <147311.rc757439564@nixpkgs.nixlore.dev>
References: <147311@nixpkgs.nixlore.dev> <147311.rc757439564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147311#discussion_r757520855
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/marp/default.nix b/pkgs/applications/office/marp/default.nix
> @@ -1,37 +1,34 @@
> [...]
>    };
>  
>    unpackPhase = ''
> -    mkdir {locales,resources}
> -    tar --delay-directory-restore -xf $src
> -    chmod u+x {locales,resources}
> +    tar -xf $src
>    '';

Do you mean, this command is the default `unpackPhase` implementation?
Removing this makes it error:
```
this derivation will be built:
  /nix/store/dsyrcfnvikari2428kvv633hdy43vg58-marp-1.4.2.drv
building '/nix/store/dsyrcfnvikari2428kvv633hdy43vg58-marp-1.4.2.drv'...
unpacking sources
unpacking source archive /nix/store/ki61hnvymiq78mzlzqz1jvs2kc95aam2-marp-cli-v1.4.2-linux.tar.gz
unpacker appears to have produced no directories
error: builder for '/nix/store/dsyrcfnvikari2428kvv633hdy43vg58-marp-1.4.2.drv' failed with exit code 1;
       last 3 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/ki61hnvymiq78mzlzqz1jvs2kc95aam2-marp-cli-v1.4.2-linux.tar.gz
       > unpacker appears to have produced no directories
       For full logs, run 'nix log /nix/store/dsyrcfnvikari2428kvv633hdy43vg58-marp-1.4.2.drv'.
```
