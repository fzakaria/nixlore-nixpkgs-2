From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nvidia module requires `pkgsi686Linux.nvidia-vaapi-driver` to be built
Date: Thu, 06 Jul 2023 14:28:55 +0000
Message-ID: <241539.c1623784610@nixpkgs.nixlore.dev>
In-Reply-To: <241539@nixpkgs.nixlore.dev>
References: <241539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241539#issuecomment-1623784610
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try rebuilding the non 32-bit version to see if it is specifically this derivation that is failing?

Ok, so that's failing too. I guess it's a meson issue then
```
$ nix build nixpkgs#nvidia-vaapi-driver -L --rebuild

nvidia-vaapi-driver> unpacking sources
nvidia-vaapi-driver> unpacking source archive /nix/store/vs16g3avvl4amq6m47kzvnqij59k8b4g-source
nvidia-vaapi-driver> source root is source
nvidia-vaapi-driver> patching sources
nvidia-vaapi-driver> updateAutotoolsGnuConfigScriptsPhase
nvidia-vaapi-driver> configuring
nvidia-vaapi-driver> meson flags: --buildtype=plain         --libdir=/nix/store/31mb3p3b3ssdq9a7g63ww7wjqchkrnzk-nvidia-vaapi-driver-0.0.10/lib --libexecdir=/nix/store/31mb3p3b3ssdq9a7g63ww7wjqchkrnzk-nvidia-vaapi-driver-0.0.10/libexec         --bindir=/nix/store/31mb3p3b3ssdq9a7g63ww7wjqchkrnzk-nvidia-vaapi-driver-0.0.10/bin --sbindir=/nix/store/31mb3p3b3ssdq9a7g63ww7wjqchkrnzk-nvidia-vaapi-driver-0.0.10/sbin         --includedir=/nix/store/31mb3p3b3ssdq9a7g63ww7wjqchkrnzk-nvidia-vaapi-driver-0.0.10/include         --mandir=/nix/store/31mb3p3b3ssdq9a7g63ww7wjqchkrnzk-nvidia-vaapi-driver-0.0.10/share/man --infodir=/nix/store/31mb3p3b3ssdq9a7g63ww7wjqchkrnzk-nvidia-vaapi-driver-0.0.10/share/info         --localedir=/nix/store/31mb3p3b3ssdq9a7g63ww7wjqchkrnzk-nvidia-vaapi-driver-0.0.10/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/31mb3p3b3ssdq9a7g63ww7wjqchkrnzk-nvidia-vaapi-driver-0.0.10
nvidia-vaapi-driver> The Meson build system
nvidia-vaapi-driver> Version: 1.1.1
nvidia-vaapi-driver> Source dir: /build/source
nvidia-vaapi-driver> Build dir: /build/source/build
nvidia-vaapi-driver> Build type: native build
nvidia-vaapi-driver> Project name: nvidia-vaapi-driver
nvidia-vaapi-driver> Project version: 0.1
nvidia-vaapi-driver> meson.build:1:0: ERROR: Executables created by c compiler gcc are not runnable.
nvidia-vaapi-driver> A full log can be found at /build/source/build/meson-logs/meson-log.txt
error: builder for '/nix/store/zvx4zfy68pfajs62sy13fmsas766x1a9-nvidia-vaapi-driver-0.0.10.drv' failed with exit code 1;
       last 10 log lines:
       > Version: 1.1.1
       > Source dir: /build/source
       > Build dir: /build/source/build
       > Build type: native build
       > Project name: nvidia-vaapi-driver
       > Project version: 0.1
       >
       > meson.build:1:0: ERROR: Executables created by c compiler gcc are not runnable.
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/zvx4zfy68pfajs62sy13fmsas766x1a9-nvidia-vaapi-driver-0.0.10.drv'.
```
