From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.openldap: fix static build, mark as broken due failing tests
Date: Thu, 01 Jun 2023 11:43:40 +0000
Message-ID: <235270.rc1213025869@nixpkgs.nixlore.dev>
In-Reply-To: <235270.patch.852d8ec9eea9@nixpkgs.nixlore.dev>
References: <235270@nixpkgs.nixlore.dev> <235270.patch.852d8ec9eea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235270#discussion_r1213025869
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -48,10 +49,10 @@ stdenv.mkDerivation rec {
> [...]
>      openssl
> -  ] ++ lib.optionals (stdenv.isLinux) [
> -    libxcrypt # causes linking issues on *-darwin
> -    systemdMinimal
> -  ];
> +  ]
> +  # causes linking issues on *-darwin
> +  ++ lib.optional (stdenv.isLinux) libxcrypt

```suggestion
  ++ lib.optional stdenv.isLinux libxcrypt
```
