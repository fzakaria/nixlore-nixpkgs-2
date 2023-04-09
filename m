From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv, mpv: add Accelerate framework on darwin
Date: Sun, 09 Apr 2023 13:39:48 +0000
Message-ID: <225378.rc1161288030@nixpkgs.nixlore.dev>
In-Reply-To: <225378.patch.e4d2b6fced30@nixpkgs.nixlore.dev>
References: <225378@nixpkgs.nixlore.dev> <225378.patch.e4d2b6fced30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225378#discussion_r1161288030
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
> @@ -211,7 +211,9 @@ stdenv.mkDerivation {
>      # tesseract & leptonica.
>      ++ lib.optionals enableTesseract [ tesseract leptonica ]
>      ++ lib.optional enableTbb tbb
> -    ++ lib.optionals stdenv.isDarwin [ bzip2 AVFoundation Cocoa VideoDecodeAcceleration CoreMedia MediaToolbox ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      bzip2 AVFoundation Cocoa VideoDecodeAcceleration CoreMedia MediaToolbox Accelerate

Just for curiousity, why bzip2 is not "global", but restricted to Darwin?
