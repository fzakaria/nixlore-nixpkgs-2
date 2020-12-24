From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_2-dev: init at dev.go2go branch
Date: Thu, 24 Dec 2020 21:56:55 +0000
Message-ID: <107538.rc548754055@nixpkgs.nixlore.dev>
In-Reply-To: <107538.patch.fd6f76bf9bb2@nixpkgs.nixlore.dev>
References: <107538@nixpkgs.nixlore.dev> <107538.patch.fd6f76bf9bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107538#discussion_r548754055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/2-dev.nix b/pkgs/development/compilers/go/2-dev.nix
> @@ -0,0 +1,262 @@
> [...]
> +
> +  # perl is used for testing go vet
> +  nativeBuildInputs = [ perl which pkgconfig patch procps ];
> +  buildInputs = [ cacert pcre ]
> +    ++ optionals stdenv.isLinux [ stdenv.cc.libc.out ]
> +    ++ optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
> +
> +  depsTargetTargetPropagated = optionals stdenv.isDarwin [ Security Foundation ];

```suggestion
  depsTargetTargetPropagated = optionals stdenv.isDarwin [ Foundation Security ];
```
