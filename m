From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Fri, 10 Jun 2022 17:04:45 +0000
Message-ID: <176464.rc894737453@nixpkgs.nixlore.dev>
In-Reply-To: <176464.patch.163ffce31d78@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.patch.163ffce31d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r894737453
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/prelink/default.nix b/pkgs/development/tools/misc/prelink/default.nix
> @@ -1,22 +1,52 @@
> [...]
>    ];
>  
> -  src = fetchurl {
> -    url = "https://people.redhat.com/jakub/prelink/prelink-${version}.tar.bz2";
> -    sha256 = "1w20f6ilqrz8ca51qhrn1n13h7q1r34k09g33d6l2vwvbrhcffb3";
> -  };
> +  preCheck = ''
> +    for f in reloc2 layout1 unprel1 tls3 cxx2 cxx3 quick1 quick2 deps1 deps2; do

`# Disable some tests because they're failing`

Also consider disabling tests for aarch64 too, since ofborg shows they're failing
