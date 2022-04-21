From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tpm2-pytss: fix build 1.1.0
Date: Thu, 21 Apr 2022 23:41:13 +0000
Message-ID: <169611.rc855666831@nixpkgs.nixlore.dev>
In-Reply-To: <169611.rc855550458@nixpkgs.nixlore.dev>
References: <169611@nixpkgs.nixlore.dev> <169611.rc855550458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169611#discussion_r855666831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
> @@ -7,22 +7,17 @@
> [...]
> -    substituteInPlace tpm2_pytss/config.py --replace \
> -      'SYSCONFDIR = CONFIG.get("sysconfdir", "/etc")' \
> -      'SYSCONFDIR = "${tpm2-tss}/etc"'
> -  '';
>  
> -  nativeBuildInputs = [ pkg-config swig ];
> +  buildInputs = with python3.pkgs; [ pkgconfig asn1crypto ];
> +  nativeBuildInputs = [ swig ];

None, its just an alias.
