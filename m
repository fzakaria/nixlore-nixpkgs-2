From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc: update 1.7.4 -> unstable-2021-08-03
Date: Tue, 10 May 2022 23:58:40 +0000
Message-ID: <171301.rc869764079@nixpkgs.nixlore.dev>
In-Reply-To: <171301.patch.db93a10d817e@nixpkgs.nixlore.dev>
References: <171301@nixpkgs.nixlore.dev> <171301.patch.db93a10d817e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171301#discussion_r869764079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/rc/default.nix b/pkgs/shells/rc/default.nix
> @@ -1,42 +1,44 @@
> [...]
>    configureFlags = [
>      "--enable-def-interp=${stdenv.shell}" #183
>      ] ++ lib.optionals historySupport [ "--with-history" ]
> -    ++ lib.optionals (readline != null) [ "--with-edit=readline" ];
> +    ++ lib.optionals readlineSupport [ "--with-edit=readline" ];
>  
> +  #reproducible-build
>    prePatch = ''

```suggestion
  postPatch = ''
```
