From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] focuswriter: 1.7.6 -> 1.8.5
Date: Tue, 05 Sep 2023 23:39:56 +0000
Message-ID: <253111.rc1316520631@nixpkgs.nixlore.dev>
In-Reply-To: <253111.rc1316457594@nixpkgs.nixlore.dev>
References: <253111@nixpkgs.nixlore.dev> <253111.rc1316457594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253111#discussion_r1316520631
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/focuswriter/default.nix b/pkgs/applications/editors/focuswriter/default.nix
> @@ -1,24 +1,37 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ pkg-config qmake qttools ];
> -  buildInputs = [ hunspell qtbase qtmultimedia ];
> +  nativeBuildInputs = [ pkg-config cmake qttools ];
> +  buildInputs = [ hunspell qtbase qtmultimedia qt5compat ];
> +
> +  dontWrapQtApps = true;

I'd had issues early on when attempting to wrap it however it looks like those are gone now.

fixed in https://github.com/NixOS/nixpkgs/pull/253111/commits/1f95a84bdaff12b56bcb653c9251dba6206c8f70
