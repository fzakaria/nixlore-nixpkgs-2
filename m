From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.21.0
Date: Mon, 22 Nov 2021 13:32:54 +0000
Message-ID: <141212.rc754282606@nixpkgs.nixlore.dev>
In-Reply-To: <141212.patch.4bc8cbaf4a12@nixpkgs.nixlore.dev>
References: <141212@nixpkgs.nixlore.dev> <141212.patch.4bc8cbaf4a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141212#discussion_r754282606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -1,64 +1,74 @@
> [...]
> +    ln -s ${lib.getBin lld}/bin/wasm-ld $out/libexec/tinygo/wasm-ld-${llvmMajor}
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/tinygo \
> +      --prefix PATH : ${lib.makeBinPath [ avrgcc avrdude openocd gcc-arm-embedded ]}:$out/libexec/tinygo \
> +      --prefix TINYGOROOT : $out/share/tinygo \
> +      --prefix GOROOT : ${go.outPath}/share/go

```suggestion
      --prefix GOROOT : ${go}/share/go
```
that isn't working?
