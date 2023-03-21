From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rootbar: mark broken on darwin
Date: Tue, 21 Mar 2023 09:41:31 +0000
Message-ID: <222294.rc1143107315@nixpkgs.nixlore.dev>
In-Reply-To: <222294.rc1142952432@nixpkgs.nixlore.dev>
References: <222294@nixpkgs.nixlore.dev> <222294.rc1142952432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222294#discussion_r1143107315
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rootbar/default.nix b/pkgs/applications/misc/rootbar/default.nix
> @@ -41,5 +41,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ AndersonTorres ];
>      platforms = platforms.unix;
> +    broken = stdenv.isDarwin;

In the worst hypothesis, it corresponds to another `broken` platform, not to "only linux".

Hey, even ordinary support for Darwin is feeble - just grep the tree to "lib.optional stdenv.isDarwin". The argument as a whole is not so strong.
