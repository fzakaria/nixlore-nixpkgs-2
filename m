From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: 0.26.5 -> 0.27.0
Date: Wed, 01 Feb 2023 14:18:04 +0000
Message-ID: <213978.rc1093287597@nixpkgs.nixlore.dev>
In-Reply-To: <213978.rc1093264400@nixpkgs.nixlore.dev>
References: <213978@nixpkgs.nixlore.dev> <213978.rc1093264400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213978#discussion_r1093287597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -118,13 +125,13 @@ buildPythonApplication rec {
> [...]
> -      ${python.interpreter} setup.py build-launcher
>        ${python.interpreter} setup.py linux-package \
>        --egl-library='${lib.getLib libGL}/lib/libEGL.so.1' \
>        --startup-notification-library='${libstartup_notification}/lib/libstartup-notification-1.so' \
>        --canberra-library='${libcanberra}/lib/libcanberra.so' \
>        --fontconfig-library='${fontconfig.lib}/lib/libfontconfig.so' \
>        ${commonOptions}
> +      ${python.interpreter} setup.py build-launcher

```suggestion
      ${python.ForBuild.interpreter} setup.py build-launcher
```
