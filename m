From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix aarch64 build
Date: Fri, 12 Mar 2021 09:58:03 +0000
Message-ID: <116032.rc593049022@nixpkgs.nixlore.dev>
In-Reply-To: <116032.patch.69a3744025aa@nixpkgs.nixlore.dev>
References: <116032@nixpkgs.nixlore.dev> <116032.patch.69a3744025aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116032#discussion_r593049022
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -55,7 +55,8 @@ common =
>          ]
>          ++ lib.optionals stdenv.isDarwin [ Security ]
>          ++ lib.optional (stdenv.isLinux || stdenv.isDarwin) libsodium
> -        ++ lib.optionals is24 [ libarchive gmock lowdown libcpuid ]
> +        ++ lib.optionals is24 [ libarchive gmock lowdown ]
> +        ++ lib.optional (stdenv.isx86_64) libcpuid

Is there a reason this shouldn't be `lib.optional (is24 && stdenv.isx86_64) libcpuid`?
