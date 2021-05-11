From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.12 -> 0.0.16
Date: Tue, 11 May 2021 11:08:21 +0000
Message-ID: <122140.rc630069129@nixpkgs.nixlore.dev>
In-Reply-To: <122140.patch.f4b90cf6d0bf@nixpkgs.nixlore.dev>
References: <122140@nixpkgs.nixlore.dev> <122140.patch.f4b90cf6d0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122140#discussion_r630069129
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/rpcs3/default.nix b/pkgs/misc/emulators/rpcs3/default.nix
> @@ -30,25 +35,32 @@ mkDerivation {
> [...]
>  
>    nativeBuildInputs = [ cmake pkg-config git ];
>  
>    buildInputs = [
>      qtbase qtquickcontrols openal glew vulkan-headers vulkan-loader libpng ffmpeg
> -    libevdev python3
> -  ] ++ lib.optional pulseaudioSupport libpulseaudio
> +    libevdev zlib libusb1 llvm curl python3

The releases provided by RPCS3 are built using a [custom LLVM fork](https://github.com/RPCS3/llvm-mirror) that includes performance improvements so I would suggest that we build LLVM from the submodule.
