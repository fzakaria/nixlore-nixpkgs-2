From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Limit exclusion of info/dir in builder.pl, fixes #242394
Date: Mon, 10 Jul 2023 00:57:13 +0000
Message-ID: <242532.rc1257595206@nixpkgs.nixlore.dev>
In-Reply-To: <242532.patch.ef2d657a01cc@nixpkgs.nixlore.dev>
References: <242532@nixpkgs.nixlore.dev> <242532.patch.ef2d657a01cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242532#discussion_r1257595206
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -126,7 +126,7 @@ sub findFiles {
>      return if
>          $relName eq "/propagated-build-inputs" ||
>          $relName eq "/nix-support" ||
> -        $relName =~ /info\/dir/ ||

used to include $ https://github.com/nixos/nixpkgs/commit/a6fcf45726bc75c0c7014ac6b5bedd56d649ca08#diff-1967dcc359700a88592924a2e08cc397d4c8ccedec0717a5f96bafc33ece5e53L61

but it was removed in 2010 https://github.com/nixos/nixpkgs/commit/a6fcf45726bc75c0c7014ac6b5bedd56d649ca08#diff-1967dcc359700a88592924a2e08cc397d4c8ccedec0717a5f96bafc33ece5e53R53

guessing he accidentally removed it when he changed the others to eq, while this was intentionally not changed
