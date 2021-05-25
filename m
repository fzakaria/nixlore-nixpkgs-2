From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdhomerun-config-gui: install path correction and warning about libhdhomerun version added
Date: Tue, 25 May 2021 00:28:03 +0000
Message-ID: <123390.rc638373051@nixpkgs.nixlore.dev>
In-Reply-To: <123390.patch.5016b92a89b3@nixpkgs.nixlore.dev>
References: <123390@nixpkgs.nixlore.dev> <123390.patch.5016b92a89b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123390#discussion_r638373051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/hdhomerun-config-gui/default.nix b/pkgs/applications/video/hdhomerun-config-gui/default.nix
> @@ -16,7 +18,9 @@ stdenv.mkDerivation rec {
>    makeFlags = [ "SUBDIRS=src" ];
>  
>    installPhase = ''
> -    install -vDm 755 src/hdhomerun_config_gui $out/usr/bin/hdhomerun_config_gui
> +  runHook preInstall
> +    install -vDm 755 src/hdhomerun_config_gui $out/bin/hdhomerun_config_gui
> +  runHook postInstall

```suggestion
    runHook preInstall
    install -vDm 755 src/hdhomerun_config_gui $out/bin/hdhomerun_config_gui
    runHook postInstall
```
