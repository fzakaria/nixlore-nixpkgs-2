From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprice32: Add <string> include
Date: Fri, 14 May 2021 13:03:50 +0000
Message-ID: <122915.rc632512575@nixpkgs.nixlore.dev>
In-Reply-To: <122915.rc632463941@nixpkgs.nixlore.dev>
References: <122915@nixpkgs.nixlore.dev> <122915.rc632463941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122915#discussion_r632512575
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/caprice32/default.nix b/pkgs/misc/emulators/caprice32/default.nix
> @@ -16,6 +19,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ desktop-file-utils pkg-config ];
>    buildInputs = [ libpng SDL freetype zlib ];
>  
> +  patches = [ ./string.patch ];

Figured it out, I need to put `lib.fakeSha256` instead of an empty hash. I will prepare an update.

Update: Applying the whole commit does not apply. I'd need to just get the diff for the single file from this commit in order for this to work.

Update2: Was just told on Discord that this is not possible. So we need to leave the patch inline.
