From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 9.4.37.v20210219 -> 9.4.39.v20210325
Date: Tue, 27 Apr 2021 09:39:56 +0000
Message-ID: <120834.rc621043676@nixpkgs.nixlore.dev>
In-Reply-To: <120834.patch.aeb90f995639@nixpkgs.nixlore.dev>
References: <120834@nixpkgs.nixlore.dev> <120834.patch.aeb90f995639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120834#discussion_r621043676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/jetty/default.nix b/pkgs/servers/http/jetty/default.nix
> @@ -15,10 +15,11 @@ stdenv.mkDerivation rec {
> [...]
> -  meta = {
> +  meta = with lib; {
>      description = "A Web server and javax.servlet container";
>      homepage = "https://www.eclipse.org/jetty/";
> -    platforms = lib.platforms.all;
> -    license = [ lib.licenses.asl20 lib.licenses.epl10 ];
> +    platforms = platforms.all;
> +    license = [ licenses.asl20 licenses.epl10 ];

```suggestion
    license = with licenses; [ asl20 epl10 ];
```
