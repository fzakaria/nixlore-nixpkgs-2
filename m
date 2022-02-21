From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Mon, 21 Feb 2022 17:42:12 +0000
Message-ID: <148257.rc811335990@nixpkgs.nixlore.dev>
In-Reply-To: <148257.rc781622691@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.rc781622691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r811335990
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
> @@ -29,15 +30,16 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> +  ] ++ optionals withLibsecret [ libsecret ];
>  
>    cmakeFlags = [
>      "-DWITH_VTE=OFF"
>      "-DWITH_TELEPATHY=OFF"
>      "-DWITH_AVAHI=OFF"
> +    "-DWITH_LIBSECRET=${if withLibsecret then "ON" else "OFF"}"

```console
[zseri@orca:~/devel/nixpkgs]$ rg -F 'then "ON" else "OFF"' | wc -l
127
```
