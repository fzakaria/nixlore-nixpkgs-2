From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix staging build for `gst_all_1.gst-plugins-bad`
Date: Sun, 12 Jun 2022 07:52:58 +0000
Message-ID: <177374.rc895127833@nixpkgs.nixlore.dev>
In-Reply-To: <177374.patch.826794479e93@nixpkgs.nixlore.dev>
References: <177374@nixpkgs.nixlore.dev> <177374.patch.826794479e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177374#discussion_r895127833
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libaom/default.nix b/pkgs/development/libraries/libaom/default.nix
> @@ -19,10 +19,8 @@ stdenv.mkDerivation rec {
>      yasm perl cmake pkg-config python3
>    ];
>  
> -  buildInputs = lib.optionals enableButteraugli [
> -    libjxl
> -    libhwy

`libhwy` is listed as an input in the begining of file. AFAIU it's not used anymore. Worth removing?
