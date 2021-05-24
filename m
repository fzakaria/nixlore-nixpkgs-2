From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Mon, 24 May 2021 01:56:25 +0000
Message-ID: <124210.rc637642031@nixpkgs.nixlore.dev>
In-Reply-To: <124210.patch.a75c0a7f8702@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.patch.a75c0a7f8702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r637642031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    ]
> +    ++ optional (!userSupport) "-DNO_USER_SUPPORT"
> +    ++ optional (!dirIndexSupport) "-DNO_DIRINDEX_SUPPORT"
> +    ++ optional (!dynamicContentSupport) "-DNO_DYNAMIC_CONTENT"
> +    ++ optional (!luaSupport) "-DNO_LUA_SUPPORT"
> +    ++ optional (!sslSupport) "-DNO_SSL_SUPPORT"
> +    ++ optional (!cgiSupport) "-DNO_CGIBIN_SUPPORT"
> +    ++ optional (htpasswdSupport) "-DDO_HTPASSWD";

```suggestion
  COPTS = [
    "-DNO_BLOCKLIST_SUPPORT" # unpackaged dependency: https://man.netbsd.org/blocklist.3
    ] ++ optional (!userSupport) "-DNO_USER_SUPPORT"
    ++ optional (!dirIndexSupport) "-DNO_DIRINDEX_SUPPORT"
    ++ optional (!dynamicContentSupport) "-DNO_DYNAMIC_CONTENT"
    ++ optional (!luaSupport) "-DNO_LUA_SUPPORT"
    ++ optional (!sslSupport) "-DNO_SSL_SUPPORT"
    ++ optional (!cgiSupport) "-DNO_CGIBIN_SUPPORT"
    ++ optional htpasswdSupport "-DDO_HTPASSWD";
```
