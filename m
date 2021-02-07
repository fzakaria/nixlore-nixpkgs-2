From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_16: init at 1.16
Date: Sun, 07 Feb 2021 02:15:12 +0000
Message-ID: <107937.rc571517437@nixpkgs.nixlore.dev>
In-Reply-To: <107937.patch.d203aa458c88@nixpkgs.nixlore.dev>
References: <107937@nixpkgs.nixlore.dev> <107937.patch.d203aa458c88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107937#discussion_r571517437
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.16.nix b/pkgs/development/compilers/go/1.16.nix
> @@ -0,0 +1,260 @@
> [...]
> +
> +  # perl is used for testing go vet
> +  nativeBuildInputs = [ perl which pkg-config patch procps ];
> +  buildInputs = [ cacert pcre ]
> +    ++ optionals stdenv.isLinux [ stdenv.cc.libc.out ]
> +    ++ optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
> +
> +  depsTargetTargetPropagated = optionals stdenv.isDarwin [ Security Foundation ];

I think you also need the following for 1.16 (plus `xcbuild` in inputs):

```
propagatedBuildInputs = optionals stdenv.isDarwin [ xcbuild ];
```

See: https://github.com/golang/go/commit/7e25bdba5e79d223566745fca2410f725a6dedda

Otherwise you won't be able to link packages inside of Nix build environment:

```
/nix/store/61kpq6gcyp94j87ni6i12vl4vpmsgb02-go-1.16rc1/share/go/pkg/tool/darwin_amd64/link: /nix/store/61kpq6gcyp94j87ni6i12vl4vpmsgb02-go-1.16rc1/share/go/pkg/tool/darwin_amd64/link: running dsymutil failed: exec: "xcrun": executable file not found in $PATH
```

Go will still work outside of Nix if you run `go`, because it will find `/usr/bin/xcrun` from developer tools.
