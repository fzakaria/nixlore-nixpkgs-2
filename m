From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tblite: init at 0.3.0
Date: Thu, 16 Mar 2023 13:11:50 +0000
Message-ID: <221291.rc1138638516@nixpkgs.nixlore.dev>
In-Reply-To: <221291.patch.6e16f9d82535@nixpkgs.nixlore.dev>
References: <221291@nixpkgs.nixlore.dev> <221291.patch.6e16f9d82535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221291#discussion_r1138638516
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/tblite/python.nix b/pkgs/development/libraries/science/chemistry/tblite/python.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = tblite.pname;
> +  version = tblite.version;
> +
> +  src = tblite.src;
> +
> +  nativeBuildInputs = [ meson ninja pkg-config ];
> +
> +  buildInputs = [ tblite ];

You use the sources from `tblite` and the package as build inputs at the same time? Does that cause ofborg to end up with an infinite recursion error?
