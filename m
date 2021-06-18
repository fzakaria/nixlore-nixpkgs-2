From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: 1.39 -> 1.40
Date: Fri, 18 Jun 2021 18:46:06 +0000
Message-ID: <127387.rc654621189@nixpkgs.nixlore.dev>
In-Reply-To: <127387.patch.12bc6bff4011@nixpkgs.nixlore.dev>
References: <127387@nixpkgs.nixlore.dev> <127387.patch.12bc6bff4011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127387#discussion_r654621189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman.nix b/pkgs/tools/networking/connman/connman.nix
> @@ -67,7 +67,9 @@ stdenv.mkDerivation rec {
>      libmnl
>      gnutls
>      readline
> -  ];
> +  ]
> +    ++ optionals (enableOpenconnect) [ openconnect ]
> +  ;

```suggestion
  ] ++ optionals (enableOpenconnect) [ openconnect ];
```
