From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tidal-hifi: generate hicolor icon set and use it in .desktop file
Date: Wed, 28 Sep 2022 19:12:19 +0000
Message-ID: <193186.rc982773976@nixpkgs.nixlore.dev>
In-Reply-To: <193186.patch.a74af67588b1@nixpkgs.nixlore.dev>
References: <193186@nixpkgs.nixlore.dev> <193186.patch.a74af67588b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193186#discussion_r982773976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tidal-hifi/default.nix b/pkgs/applications/audio/tidal-hifi/default.nix
> @@ -107,7 +109,15 @@ stdenv.mkDerivation rec {
>        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
>        "''${gappsWrapperArgs[@]}"
>      substituteInPlace $out/share/applications/tidal-hifi.desktop --replace \
> -      "/opt/tidal-hifi/tidal-hifi" "tidal-hifi"
> +      "/opt/tidal-hifi/tidal-hifi" "tidal-hifi" \
> +      --replace "/usr/share/icons/hicolor/0x0/apps/tidal-hifi.png" "tidal-hifi.png"

```suggestion
   substituteInPlace $out/share/applications/tidal-hifi.desktop \
     --replace "/opt/tidal-hifi/tidal-hifi" "tidal-hifi" \
     --replace "/usr/share/icons/hicolor/0x0/apps/tidal-hifi.png" "tidal-hifi.png"
```
