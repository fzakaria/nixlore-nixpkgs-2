From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-cadet-pinball: fix darwin build
Date: Thu, 31 Mar 2022 10:44:48 +0000
Message-ID: <166506.rc839457932@nixpkgs.nixlore.dev>
In-Reply-To: <166506.rc839100650@nixpkgs.nixlore.dev>
References: <166506@nixpkgs.nixlore.dev> <166506.rc839100650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166506#discussion_r839457932
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-cadet-pinball/default.nix b/pkgs/games/space-cadet-pinball/default.nix
> @@ -38,15 +38,21 @@ stdenv.mkDerivation rec {
> [...]
>      install ${assets}/*.{DAT,DOC,MID,BMP,INF} ${assets}/Sounds/*.WAV $out/lib/SpaceCadetPinball
>  
>      # Assets are loaded from the directory of the program is stored in
>      # https://github.com/k4zmu2a/SpaceCadetPinball/blob/de13d4e326b2dfa8e6dfb59815c0a8b9657f942d/SpaceCadetPinball/winmain.cpp#L119
> -    mv $out/bin/SpaceCadetPinball $out/lib/SpaceCadetPinball
> +    cp ../bin/SpaceCadetPinball $out/bin
> +    cp $out/bin/SpaceCadetPinball $out/lib/SpaceCadetPinball
>      makeWrapper $out/lib/SpaceCadetPinball/SpaceCadetPinball $out/bin/SpaceCadetPinball

Ahh, I found it, the cmakelists.txt file has specifically omitted installation on darwin 

https://github.com/k4zmu2a/SpaceCadetPinball/blob/0f88e43ba261bc21fa5c3ef9d44969a2a079d0de/CMakeLists.txt#L221

Perhaps you can just patch that out instead of manually writing the whole install phase using
```
sed -i 's|AND NOT APPLE||' CMakeLists.txt
```
I dont know if macos uses the other files, but they cant hurt. Another option could be to write an install phase specifically for macos while leaving the original one intact. I think we should keep the original one as it automatically installs many other files all of which are useful for linux users (namely desktop files and icons).
