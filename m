From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: add util-linuxMinimal to nativeBuildInputs; skip flakey test
Date: Mon, 22 Mar 2021 23:21:17 +0000
Message-ID: <117295.rc599139076@nixpkgs.nixlore.dev>
In-Reply-To: <117295.patch.d8f34457643b@nixpkgs.nixlore.dev>
References: <117295@nixpkgs.nixlore.dev> <117295.patch.d8f34457643b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117295#discussion_r599139076
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -57,6 +57,7 @@ common =
>          ++ lib.optional (stdenv.isLinux || stdenv.isDarwin) libsodium
>          ++ lib.optionals is24 [ libarchive gmock lowdown ]
>          ++ lib.optional (is24 && stdenv.isx86_64) libcpuid
> +        ++ lib.optionals (is24 && stdenv.isLinux) [ util-linuxMinimal ]

If you feel like rebasing again, that would be a case for `lib.optional` :)
