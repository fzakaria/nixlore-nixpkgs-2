From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: fix build on darwin
Date: Thu, 14 Jul 2022 20:38:18 +0000
Message-ID: <181511.rc921551398@nixpkgs.nixlore.dev>
In-Reply-To: <181511.patch.3ad87b453730@nixpkgs.nixlore.dev>
References: <181511@nixpkgs.nixlore.dev> <181511.patch.3ad87b453730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181511#discussion_r921551398
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zchunk/default.nix b/pkgs/development/libraries/zchunk/default.nix
> @@ -20,6 +21,13 @@ stdenv.mkDerivation rec {
>      hash = "sha256-7H1WF5VkpA65xCdEa0Sw4r4jj+kGhDVCMr5AeE+3Ii4=";
>    };
>  
> +  # unbreak on darwin by finding argp-standaline
> +  patches = lib.optional stdenv.isDarwin (fetchpatch {
> +    name = "0001-meson-fix-argp-standalone-wrap-and-find_library.patch";
> +    url = "https://github.com/buildroot/buildroot/raw/master/package/zchunk/0001-meson-fix-argp-standalone-wrap-and-find_library.patch";

You're probably going to need to fix this URL to a specific SHA, otherwise if they ever update the patch this build will break?

Or download the patch and commt it to nixpkgs, so it doesn't need to grab it off the internet.
