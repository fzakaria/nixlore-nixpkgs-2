From: "udf" <udf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tdesktop: 2.7.1 -> 2.7.4
Date: Wed, 28 Apr 2021 22:36:07 +0000
Message-ID: <120994.rc622611770@nixpkgs.nixlore.dev>
In-Reply-To: <120994.rc622342712@nixpkgs.nixlore.dev>
References: <120994@nixpkgs.nixlore.dev> <120994.rc622342712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120994#discussion_r622611770
X-GitHub-Login: udf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -20,27 +20,39 @@ with lib;
>  
>  let
>    tg_owt = callPackage ./tg_owt.nix {};
> -  tgcalls-gcc10-fix = fetchpatch { # "Fix build on GCC 10, second attempt."
> -    url = "https://github.com/TelegramMessenger/tgcalls/commit/eded7cc540123eaf26361958b9a61c65cb2f7cfc.patch";
> -    sha256 = "19n1hvn44pp01zc90g93vq2bcr2gdnscaj5il9f82klgh4llvjli";
> +  webviewPatch = writeTextFile {

No reason, just didn't realise there was a git mirror of the Arch community repo
