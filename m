From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.pg: use pkg-config instead of pg_config
Date: Fri, 16 Jun 2023 00:46:15 +0000
Message-ID: <237858.rc1231661586@nixpkgs.nixlore.dev>
In-Reply-To: <237858.rc1230688195@nixpkgs.nixlore.dev>
References: <237858@nixpkgs.nixlore.dev> <237858.rc1230688195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237858#discussion_r1231661586
X-GitHub-Login: tie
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

Thanks, subscribed to PR updates.
