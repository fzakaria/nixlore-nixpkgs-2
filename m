From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wapm-cli: 0.5.5 -> 0.5.6
Date: Tue, 01 Nov 2022 15:13:18 +0000
Message-ID: <197350.rc1010549916@nixpkgs.nixlore.dev>
In-Reply-To: <197350.patch.5d1526336cae@nixpkgs.nixlore.dev>
References: <197350@nixpkgs.nixlore.dev> <197350.patch.5d1526336cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197350#discussion_r1010549916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/wapm/cli/default.nix b/pkgs/tools/package-management/wapm/cli/default.nix
> @@ -10,19 +11,20 @@
> [...]
> -    sha256 = "sha256-BKBd1tJwV4VOjRnAx/spQy3LIXzujrO2SS5eA1uybNA=";
> +    sha256 = "sha256-QgQQ0lbr7Ggd2HmKlu/5TMFISxrwKWstoAq8e776l8I=";
>    };
>  
> -  cargoSha256 = "sha256-dv04AXOnzizjq/qx3qy524ylQHgE4gIBgeYI+2IRTug=";
> +  cargoSha256 = "sha256-F4BvP1yMJ06QgocD6InwkfHtJIsEkOfxuaaalksJCew=";
>  
>    buildInputs = [ libiconv openssl ]

```suggestion
  buildInputs = lib.optionals stdenv.isLinux [ openssl pkg-config ]
```
or is openssl used on darwin, too? That is not always the case.
