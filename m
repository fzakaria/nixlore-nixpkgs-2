From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [py]qtwebengine: meta.platforms; use in qutebrowser, calibre
Date: Wed, 27 Apr 2022 21:22:23 +0000
Message-ID: <170196.rc860255521@nixpkgs.nixlore.dev>
In-Reply-To: <170196.rc859957285@nixpkgs.nixlore.dev>
References: <170196@nixpkgs.nixlore.dev> <170196.rc859957285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170196#discussion_r860255521
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -114,6 +113,8 @@ mkDerivation rec {
>        pycryptodome
>        # the following are distributed with calibre, but we use upstream instead
>        odfpy
> +    ] ++ lib.optionals (lib.lists.any (p: p == stdenv.hostPlatform.system) pyqtwebengine.meta.platforms) [

Done.
