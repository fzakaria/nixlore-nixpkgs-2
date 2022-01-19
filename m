From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murmur: Deprecate old name
Date: Wed, 19 Jan 2022 09:24:07 +0000
Message-ID: <140147.rc787529371@nixpkgs.nixlore.dev>
In-Reply-To: <140147.rc720527218@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev> <140147.rc720527218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147#discussion_r787529371
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -72,66 +50,52 @@ let
>      type = "mumble";
>  
>      nativeBuildInputs = [ qt5.qttools ];
> -    buildInputs = [ libopus libsndfile speex qt5.qtsvg rnnoise ]
> +    buildInputs = [ libopus libsndfile speex qt5.qtsvg rnnoise flac libogg libvorbis ]
>        ++ lib.optional stdenv.isLinux alsa-lib

Removed the check for `platforms.linux`. Instead, I let it depend on `!jackSupport`
