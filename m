From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: build in release mode instead of debug mode
Date: Thu, 03 Jun 2021 14:44:55 +0000
Message-ID: <125505.rc644856716@nixpkgs.nixlore.dev>
In-Reply-To: <125505.rc644840944@nixpkgs.nixlore.dev>
References: <125505@nixpkgs.nixlore.dev> <125505.rc644840944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125505#discussion_r644856716
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
>      "-DKEEPASSXC_BUILD_TYPE=Release"

As far as I can see from the code, if `-DKEEPASSXC_BUILD_TYPE=Release` is not set, then `CMakelists.txt` may append `-snapshot` to the version string and it may show a warning dialog to the user saying that it's a pre-release.

It appears the above flag is orthogonal to `-DCMAKE_BUILD_TYPE=Release`, which changes the compilation flags.
