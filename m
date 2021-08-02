From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 1.8.9 -> 1.8.11
Date: Mon, 02 Aug 2021 15:36:29 +0000
Message-ID: <131857.rc681074545@nixpkgs.nixlore.dev>
In-Reply-To: <131857.patch.99dad34bf7ea@nixpkgs.nixlore.dev>
References: <131857@nixpkgs.nixlore.dev> <131857.patch.99dad34bf7ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131857#discussion_r681074545
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fluent-bit/default.nix b/pkgs/tools/misc/fluent-bit/default.nix
> @@ -1,26 +1,34 @@
> [...]
>  
> -  buildInputs = lib.optionals stdenv.isLinux [ systemd ];
> +  buildInputs = [ openssl ]
> +    ++ lib.optionals stdenv.isLinux [ systemd ];
>  
>    cmakeFlags = [ "-DFLB_METRICS=ON" "-DFLB_HTTP_SERVER=ON" ];
>  
>    patches = lib.optionals stdenv.isDarwin [ ./fix-luajit-darwin.patch ];

According to the ofborg log this patch is already applied in the new version on darwin
