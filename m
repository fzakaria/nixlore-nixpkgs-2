From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut-bin: init at 3.33.1
Date: Thu, 18 Mar 2021 20:12:57 +0000
Message-ID: <108512.rc597210226@nixpkgs.nixlore.dev>
In-Reply-To: <108512@nixpkgs.nixlore.dev>
References: <108512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108512#discussion_r597210226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lossless-cut-bin/appimage.nix b/pkgs/applications/video/lossless-cut-bin/appimage.nix
> @@ -0,0 +1,48 @@
> [...]
> +    substituteInPlace $out/share/applications/${nameExecutable}.desktop \
> +        --replace AppRun ${nameExecutable}
> +  '';
> +
> +  meta.platforms = with lib.platforms;
> +    (lib.lists.intersectLists x86_64 (
> +      linux ++ freebsd ++ netbsd ++ openbsd
> +    ));

```suggestion
  meta.platforms = with lib.platforms; [ "x86_64-linux" ];
```
