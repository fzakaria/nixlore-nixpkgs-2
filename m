From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Fri, 13 Jan 2023 21:14:00 +0000
Message-ID: <204198.rc1070063432@nixpkgs.nixlore.dev>
In-Reply-To: <204198.rc1069973245@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.rc1069973245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1070063432
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dav1d/default.nix b/pkgs/development/libraries/dav1d/default.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>      "-Denable_examples=${lib.boolToString withExamples}"
>    ];
>  
> -  doCheck = true;
> +  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;

If you don't know of many package whose checks can run on the buildPlatform, sure. Just revert my patch again in your PR then.
