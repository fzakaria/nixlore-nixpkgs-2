From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init phetch
Date: Fri, 27 Jan 2023 00:23:51 +0000
Message-ID: <191715.rc1088470512@nixpkgs.nixlore.dev>
In-Reply-To: <191715.patch.070069676ea1@nixpkgs.nixlore.dev>
References: <191715@nixpkgs.nixlore.dev> <191715.patch.070069676ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191715#discussion_r1088470512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gopher/phetch/default.nix b/pkgs/applications/networking/gopher/phetch/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config scdoc which ];
> +  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security ];
> +
> +  postInstall = ''
> +    make manual
> +    mkdir -p $out $man/share/man/man1
> +    install -m644 doc/phetch.1 $man/share/man/man1

```suggestion
    installMagPage doc/phetch.1
```
