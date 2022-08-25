From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conserver: init at 8.2.7
Date: Thu, 25 Aug 2022 15:02:53 +0000
Message-ID: <181543.rc955084447@nixpkgs.nixlore.dev>
In-Reply-To: <181543.rc954587996@nixpkgs.nixlore.dev>
References: <181543@nixpkgs.nixlore.dev> <181543.rc954587996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181543#discussion_r955084447
X-GitHub-Login: sarcasticadmin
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

Yes it is, one is the client config and the other is the server config.  I called it out in an above comment: https://github.com/NixOS/nixpkgs/pull/181543#issuecomment-1186350878

But specifically:

```
Set --with-ccffile=/dev/null" "--with-cffile=/dev/null" so the default location wouldnt be $out/etc/conserver.cf or $out/etc/console.cf since a config is up to the user and can be passed with -C
```
