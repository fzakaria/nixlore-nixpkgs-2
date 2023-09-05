From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] focuswriter: 1.7.6 -> 1.8.5
Date: Tue, 05 Sep 2023 21:57:23 +0000
Message-ID: <253111.rc1316457594@nixpkgs.nixlore.dev>
In-Reply-To: <253111.patch.4769537b2696@nixpkgs.nixlore.dev>
References: <253111@nixpkgs.nixlore.dev> <253111.patch.4769537b2696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253111#discussion_r1316457594
X-GitHub-Login: NickCao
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

Why aren't we wrapping it?
