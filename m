From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Tue, 25 May 2021 12:00:04 +0000
Message-ID: <124210.rc638720997@nixpkgs.nixlore.dev>
In-Reply-To: <124210.rc637642118@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.rc637642118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r638720997
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    ++ optional (!luaSupport) "-DNO_LUA_SUPPORT"
> +    ++ optional (!sslSupport) "-DNO_SSL_SUPPORT"
> +    ++ optional (!cgiSupport) "-DNO_CGIBIN_SUPPORT"
> +    ++ optional (htpasswdSupport) "-DDO_HTPASSWD";
> +
> +  _LDADD = [ "-lcrypt" "-lm" ]
> +    ++ optional (luaSupport) "-llua"
> +    ++ optionals (sslSupport) [ "-lssl" "-lcrypto" ];

While this would work here, eg. `!luaSupport` (a few lines above) is not valid without parentheses, and I'm not sure I like the idea of making this inconsistent. Is this a convention I'm not aware of?
