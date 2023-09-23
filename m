From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iowow: init at 1.4.16
Date: Sat, 23 Sep 2023 03:42:05 +0000
Message-ID: <256797.rc1334914428@nixpkgs.nixlore.dev>
In-Reply-To: <256797.patch.e934f363153d@nixpkgs.nixlore.dev>
References: <256797@nixpkgs.nixlore.dev> <256797.patch.e934f363153d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256797#discussion_r1334914428
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iowow/package.nix b/pkgs/by-name/io/iowow/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace src/tmpl/libiowow.pc.in \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_BINDIR@ @CMAKE_INSTALL_FULL_BINDIR@
> +  '';

Please submit upstream 

The proper way would be https://github.com/jtojnar/cmake-snips/#concatenating-paths-when-building-pkg-config-files
