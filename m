From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tdesktop: 2.7.1 -> 2.7.4
Date: Wed, 28 Apr 2021 16:23:50 +0000
Message-ID: <120994.rc622342712@nixpkgs.nixlore.dev>
In-Reply-To: <120994.patch.8aabd8e0d59d@nixpkgs.nixlore.dev>
References: <120994@nixpkgs.nixlore.dev> <120994.patch.8aabd8e0d59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120994#discussion_r622342712
X-GitHub-Login: primeos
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

Any reason to use `writeTextFile` here? Usually we just add patches as files or use `fetchpatch`. The latter is actually preferred: https://nixos.org/manual/nixpkgs/unstable/#sec-patches

So in this case I'd actually fetch https://github.com/archlinux/svntogit-community/blob/013eff77a13b6c2629a04e07a4d09dbe60c8ca48/trunk/fix-webview-includes.patch.

Upstream link (but irrelevant as not yet merged): https://github.com/desktop-app/lib_webview/pull/1
