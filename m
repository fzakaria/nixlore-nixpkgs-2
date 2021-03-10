From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.thumbnail: init at unstable-2020-01-16
Date: Wed, 10 Mar 2021 19:08:08 +0000
Message-ID: <115800.rc591795098@nixpkgs.nixlore.dev>
In-Reply-To: <115800.patch.6fe976fde218@nixpkgs.nixlore.dev>
References: <115800@nixpkgs.nixlore.dev> <115800.patch.6fe976fde218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115800#discussion_r591795098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/thumbnail.nix b/pkgs/applications/video/mpv/scripts/thumbnail.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  patchPhase = ''
> +    runHook prePatch
> +    substituteInPlace concat_files.py \
> +      --replace "#!/usr/bin/env python3" "#!${python3.interpreter}"
> +    runHook postPatch
> +  '';

```suggestion
  postPatch = ''
    patchShebangs concat_files.py
  '';
```
