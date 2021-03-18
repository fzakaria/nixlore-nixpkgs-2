From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut-bin: init at 3.33.1
Date: Thu, 18 Mar 2021 20:10:58 +0000
Message-ID: <108512.rc597209030@nixpkgs.nixlore.dev>
In-Reply-To: <108512@nixpkgs.nixlore.dev>
References: <108512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108512#discussion_r597209030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lossless-cut-bin/windows.nix b/pkgs/applications/video/lossless-cut-bin/windows.nix
> @@ -0,0 +1,46 @@
> [...]
> +    mkdir -p $out/bin
> +    mkdir -p $out/libexec
> +    cd ..
> +    mv ${nameSourceBase} $out/libexec
> +
> +  '' + (getSymlinkCommand "${nameSourceBase}/${nameExecutable}" "$out/bin/${nameExecutable}");
> +
> +  meta.platforms = with lib.platforms; windows;

```suggestion
  meta.platforms = lib.platforms.windows;
```
