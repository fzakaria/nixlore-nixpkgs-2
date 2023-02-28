From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: init at 0.2.0
Date: Tue, 28 Feb 2023 18:11:36 +0000
Message-ID: <218422.rc1120558703@nixpkgs.nixlore.dev>
In-Reply-To: <218422.patch.b93460e13404@nixpkgs.nixlore.dev>
References: <218422@nixpkgs.nixlore.dev> <218422.patch.b93460e13404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218422#discussion_r1120558703
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  # crypto extensions, but liboqs depens on these
> +  preBuild = lib.optionalString targetPlatform.isAarch
> +    ''NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -march=armv8-a+crypto"'';
> +
> +  preInstall = ''
> +    install -D rp $out/bin/rp
> +    wrapProgram $out/bin/rp --prefix PATH : "${ rpBinPath }"
> +    ls -lah

```suggestion
```
