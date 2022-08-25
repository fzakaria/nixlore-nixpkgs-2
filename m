From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conserver: init at 8.2.7
Date: Thu, 25 Aug 2022 07:18:25 +0000
Message-ID: <181543.rc954587996@nixpkgs.nixlore.dev>
In-Reply-To: <181543.patch.8cbac7045d5d@nixpkgs.nixlore.dev>
References: <181543@nixpkgs.nixlore.dev> <181543.patch.8cbac7045d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181543#discussion_r954587996
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/conserver/default.nix b/pkgs/tools/misc/conserver/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  buildInputs = [ ]
> +    ++ lib.optionals (freeipmiSupport) [ freeipmi ]
> +    ++ lib.optionals (gssapiSupport) [ libkrb5 ]
> +    ++ lib.optionals (opensslSupport) [ openssl ];
> +
> +  configureFlags = [ "--with-ccffile=/dev/null" "--with-cffile=/dev/null" ]

I haven't looked at the makefiles, but is having both `--with-ccffile` and `--with-cffile` intentional?
