From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Thu, 07 Jan 2021 13:49:17 +0000
Message-ID: <91674.rc553337294@nixpkgs.nixlore.dev>
In-Reply-To: <91674.patch.8deca0d42064@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev> <91674.patch.8deca0d42064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#discussion_r553337294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/default.nix b/pkgs/applications/audio/zynaddsubfx/default.nix
> @@ -1,30 +1,118 @@
> [...]
> +assert jackSupport -> libjack2 != null;
> +assert lashSupport -> lash != null;
> +assert portaudioSupport -> portaudio != null;
> +
> +assert builtins.any (g: guiModule == g) [ "fltk" "ntk" "zest" "off" ];
> +assert guiModule == "fltk" -> fltk13 != null && libjpeg != null && libXpm != null;
> +assert guiModule == "ntk" -> ntk != null && cairo != null && libXpm != null;
> +assert guiModule == "zest" -> libGL != null && libX11 != null;

```suggestion
```
