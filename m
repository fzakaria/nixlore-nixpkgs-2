From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qtkeychain: 0.9.1 -> 0.12.0
Date: Wed, 04 Aug 2021 14:50:46 +0000
Message-ID: <132457.rc682691372@nixpkgs.nixlore.dev>
In-Reply-To: <132457.patch.e6a3b8597ac9@nixpkgs.nixlore.dev>
References: <132457@nixpkgs.nixlore.dev> <132457.patch.e6a3b8597ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132457#discussion_r682691372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtkeychain/default.nix b/pkgs/development/libraries/qtkeychain/default.nix
> @@ -1,27 +1,24 @@
> [...]
> -    sha256 = "0h4wgngn2yl35hapbjs24amkjfbzsvnna4ixfhn87snjnq5lmjbc"; # v0.9.1
> +    sha256 = "0gi1nx4bcc1vwfw41cif3xi2i59229vy0kc2r5959d8n6yv31kfr"; # v0.9.1
>    };
>  
>    dontWrapQtApps = true;
>  
> -  patches = (if withQt5 then [] else [ ./0001-Fixes-build-with-Qt4.patch ]) ++ (if stdenv.isDarwin then [ ./0002-Fix-install-name-Darwin.patch ] else []);
> +  patches = lib.optional stdenv.isDarwin ./0002-Fix-install-name-Darwin.patch;

Does it break if we apply it all the time?
