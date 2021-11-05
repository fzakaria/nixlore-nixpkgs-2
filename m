From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Fri, 05 Nov 2021 19:49:41 +0000
Message-ID: <144772.rc743937166@nixpkgs.nixlore.dev>
In-Reply-To: <144772.r799271553@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev> <144772.r799271553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#discussion_r743937166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-core/core.nix b/pkgs/development/embedded/arduino/arduino-core/core.nix
> @@ -0,0 +1,248 @@
> [...]
> +      rm -r arduino_dist
> +      # Extract and patch the Teensyduino installer
> +      cp ${teensyduino_src} ./TeensyduinoInstall.${teensy_architecture}
> +      chmod +w ./TeensyduinoInstall.${teensy_architecture}
> +      upx -d ./TeensyduinoInstall.${teensy_architecture}
> +      patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +          --set-rpath "${teensy_libpath}" \
> +          ./TeensyduinoInstall.${teensy_architecture}

```suggestion
        --set-rpath "${teensy_libpath}" \
        ./TeensyduinoInstall.${teensy_architecture}
```
