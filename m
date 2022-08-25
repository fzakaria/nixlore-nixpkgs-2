From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conserver: init at 8.2.7
Date: Thu, 25 Aug 2022 15:05:31 +0000
Message-ID: <181543.rc955087670@nixpkgs.nixlore.dev>
In-Reply-To: <181543.rc954588424@nixpkgs.nixlore.dev>
References: <181543@nixpkgs.nixlore.dev> <181543.rc954588424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181543#discussion_r955087670
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/conserver/default.nix b/pkgs/tools/misc/conserver/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    ++ lib.optionals (freeipmiSupport) [ "--with-freeipmi=${freeipmi}/include" ]
> +    ++ lib.optionals (gssapiSupport) [ "--with-gssapi=${libkrb5.dev}/include" ]
> +    ++ lib.optionals (ipv6Support) [ "--with-ipv6" ]
> +    ++ lib.optionals (opensslSupport) [ "--with-openssl=${openssl.dev}/include" ]
> +    ++ lib.optionals (trustUdsCredSupport) [ "--with-trust-uds-cred" ]
> +    ++ lib.optionals (udsSupport) [ "--with-uds" ];
> +
> +  # Disabled due to exist upstream cases failing 8/15 tests

It could be the network, but Im not sure. I have some specific results called out in the above comment: https://github.com/NixOS/nixpkgs/pull/181543#issuecomment-1186350878

It is doing things with loopback which might be why the behavior differs in the sandbox? https://github.com/bstansell/conserver/blob/master/test/dotest#L29

Open to ideas about how to test this but wasnt sure how to drop into the tests as they are running during the `nix-build`
