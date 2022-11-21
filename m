From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 21 Nov 2022 10:34:53 +0000
Message-ID: <202015.rc1027841168@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1027833562@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1027833562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1027841168
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -30,6 +31,18 @@ in gcc11Stdenv.mkDerivation {
> [...]
> +  postPatch = ''
> +    mkdir serenity
> +    cp -r ${serenity}/* serenity
> +    chmod -R +w serenity
> +  ''
> +  # https://github.com/SerenityOS/serenity/issues/10055
> +  + lib.optionalString stdenv.isDarwin ''
> +    sed -i '/MACOSX_BUNDLE/d' CMakeLists.txt

The output `$out/bundle/Ladybird.app` appears to be corrupted. I removed these lines so as not to bundle the package, i.e. the binaries reside in `$out/bin` like on Linux.
