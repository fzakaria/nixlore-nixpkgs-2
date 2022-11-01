From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wapm-cli: 0.5.5 -> 0.5.6
Date: Tue, 01 Nov 2022 15:13:21 +0000
Message-ID: <197350.rc1010549983@nixpkgs.nixlore.dev>
In-Reply-To: <197350.patch.5d1526336cae@nixpkgs.nixlore.dev>
References: <197350@nixpkgs.nixlore.dev> <197350.patch.5d1526336cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197350#discussion_r1010549983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/wapm/cli/default.nix b/pkgs/tools/package-management/wapm/cli/default.nix
> @@ -10,19 +11,20 @@
> [...]
>  
> -  cargoSha256 = "sha256-dv04AXOnzizjq/qx3qy524ylQHgE4gIBgeYI+2IRTug=";
> +  cargoSha256 = "sha256-F4BvP1yMJ06QgocD6InwkfHtJIsEkOfxuaaalksJCew=";
>  
>    buildInputs = [ libiconv openssl ]
> -    ++ lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
> +    ++ lib.optionals stdenv.isDarwin [ Security SystemConfiguration ]
> +    ++ lib.optionals stdenv.isLinux [ pkg-config ];

```suggestion
    ++ lib.optionals stdenv.isDarwin [ libiconv Security SystemConfiguration ];
```
libiconv is null on linux
