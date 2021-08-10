From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl-1.0.2u: Add patch for darwin64-arm64
Date: Tue, 10 Aug 2021 22:01:07 +0000
Message-ID: <133415.rc686350755@nixpkgs.nixlore.dev>
In-Reply-To: <133415.patch.0a44a61f3928@nixpkgs.nixlore.dev>
References: <133415@nixpkgs.nixlore.dev> <133415.patch.0a44a61f3928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133415#discussion_r686350755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -185,7 +185,10 @@ in {
>        (if stdenv.hostPlatform.isDarwin
>         then ./1.0.2/use-etc-ssl-certs-darwin.patch
>         else ./1.0.2/use-etc-ssl-certs.patch)
> -    ];
> +    ] ++ (if stdenv.hostPlatform.system == "aarch64-darwin"
> +      then [ ./1.0.2/darwin64-arm64.patch ]
> +      else []

```suggestion
    ] ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-darwin") [
      ./1.0.2/darwin64-arm64.patch
    ]
```
