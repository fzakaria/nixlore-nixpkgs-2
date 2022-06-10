From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Fri, 10 Jun 2022 17:35:26 +0000
Message-ID: <176464.rc894761927@nixpkgs.nixlore.dev>
In-Reply-To: <176464.rc894737453@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.rc894737453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r894761927
X-GitHub-Login: SuperSandro2000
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

Thats only a mirror. Real upstream is https://git.yoctoproject.org/prelink-cross/
