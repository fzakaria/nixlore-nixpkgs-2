From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unbound: optionally support DNS-over-HTTPS
Date: Fri, 01 Jan 2021 19:19:01 +0000
Message-ID: <108151.rc550797749@nixpkgs.nixlore.dev>
In-Reply-To: <108151.patch.e66cdee908cd@nixpkgs.nixlore.dev>
References: <108151@nixpkgs.nixlore.dev> <108151.patch.e66cdee908cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108151#discussion_r550797749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -31,7 +34,9 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "lib" "man" ]; # "dev" would only split ~20 kB
>  
> -  buildInputs = [ openssl nettle expat libevent ] ++ lib.optionals withSystemd [ pkg-config systemd ];
> +  buildInputs = [ openssl nettle expat libevent ]
> +                    ++ lib.optionals withSystemd [ pkg-config systemd ]
> +                    ++ lib.optionals withDoH [ libnghttp2 ];

```suggestion
  buildInputs = [ openssl nettle expat libevent ]
    ++ lib.optionals withSystemd [ pkg-config systemd ]
    ++ lib.optionals withDoH [ libnghttp2 ];
```
