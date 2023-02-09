From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.opcache: remove flaky test on darwin
Date: Thu, 09 Feb 2023 21:52:29 +0000
Message-ID: <215539.rc1102060817@nixpkgs.nixlore.dev>
In-Reply-To: <215539.patch.7a09daa9139d@nixpkgs.nixlore.dev>
References: <215539@nixpkgs.nixlore.dev> <215539.patch.7a09daa9139d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215539#discussion_r1102060817
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -413,6 +413,15 @@ lib.makeScope pkgs.newScope (self: with self; {
>              valgrind.dev
>            ];
>            zendExtension = true;
> +          postPatch = lib.optional stdenv.isDarwin ''

This will turn it into a list, you want `lib.optionalString`.
