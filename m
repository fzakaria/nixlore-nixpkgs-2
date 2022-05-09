From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreoffice-still: 7.1.8.1 -> 7.2.6.2
Date: Mon, 09 May 2022 04:05:19 +0000
Message-ID: <172046.rc867616088@nixpkgs.nixlore.dev>
In-Reply-To: <172046.rc867547081@nixpkgs.nixlore.dev>
References: <172046@nixpkgs.nixlore.dev> <172046.rc867547081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172046#discussion_r867616088
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/src-still/override.nix b/pkgs/applications/office/libreoffice/src-still/override.nix
> @@ -6,8 +6,8 @@ attrs:
>    '';
>    configureFlags = attrs.configureFlags ++ [
>      (lib.enableFeature kdeIntegration "kf5")
> -    "--with-commons-logging-jar=${commonsLogging}/share/java/commons-logging-1.2.jar"
> -    "--without-system-qrcodegen"
> +    "--without-system-zxing"

Ouch, this is worse than I thought. KhronosGroup/SPIRV-Tools#3905 is a similar bug from October 2020 that concerns broken pkg-config files when CMAKE_INSTALL_{INCLUDE,LIB}DIR is absolute (and with the Nixpkgs CMake tooling it is), it’s still unfixed, and the .pc files for spirv-tools in Nixpkgs are similarly broken. Honestly it seems like .pc files in all CMake-built projects should be suspect.
