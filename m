From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.pg: use pkg-config instead of pg_config
Date: Thu, 15 Jun 2023 09:03:22 +0000
Message-ID: <237858.rc1230688195@nixpkgs.nixlore.dev>
In-Reply-To: <237858.patch.1a54459c1057@nixpkgs.nixlore.dev>
References: <237858@nixpkgs.nixlore.dev> <237858.patch.1a54459c1057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237858#discussion_r1230688195
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -573,9 +573,14 @@ in
> [...]
> -    ];
> +    # Force pkg-config lookup for libpq.
> +    # See https://github.com/ged/ruby-pg/blob/6629dec6656f7ca27619e4675b45225d9e422112/ext/extconf.rb#L34-L55
> +    #
> +    # Note that setting --with-pg-config=${postgresql}/bin/pg_config would add
> +    # an unnecessary reference to the entire postgresql package.
> +    buildFlags = [ "--with-pg-config=ignore" ];
> +    nativeBuildInputs = [ pkg-config ];

just for reference, https://github.com/NixOS/nixpkgs/pull/234470 once that gets merged we can just switch to use libpq instead of postgresql
