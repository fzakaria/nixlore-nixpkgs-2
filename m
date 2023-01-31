From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: add meta section to modules
Date: Tue, 31 Jan 2023 15:11:38 +0000
Message-ID: <208161.rc1092074001@nixpkgs.nixlore.dev>
In-Reply-To: <208161.patch.0d58522055e7@nixpkgs.nixlore.dev>
References: <208161@nixpkgs.nixlore.dev> <208161.patch.0d58522055e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208161#discussion_r1092074001
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -189,7 +189,8 @@ stdenv.mkDerivation {
>    meta = if meta != null then meta else {
>      description = "A reverse proxy and lightweight webserver";
>      homepage    = "http://nginx.org";
> -    license     = licenses.bsd2;
> +    license     = [ licenses.bsd2 ]
> +      ++ lib.foldr (a: b: a ++ b) [ ] (map (m: m.meta.license) modules);

Couldn't this just be a `concatMap`?
