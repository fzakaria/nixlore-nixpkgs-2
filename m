From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akonadi: Add package argument for PostgreSQL support
Date: Sun, 02 Oct 2022 09:38:00 +0000
Message-ID: <182195.rc985210044@nixpkgs.nixlore.dev>
In-Reply-To: <182195.rc975645087@nixpkgs.nixlore.dev>
References: <182195@nixpkgs.nixlore.dev> <182195.rc975645087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182195#discussion_r985210044
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/akonadi/default.nix b/pkgs/applications/kde/akonadi/default.nix
> @@ -26,17 +32,21 @@ mkDerivation {
> [...]
> +    ''-DNIXPKGS_POSTGRES_INITDB=\"${lib.optionalString postgresSupport "${lib.getBin postgresql}/bin/initdb"}\"''
>      ''-DNIX_OUT=\"${placeholder "out"}\"''
>      ''-I${lib.getDev kio}/include/KF5''  # Fixes: kio_version.h: No such file or directory
>    ];
>  
> +  cmakeFlags = [
> +    "-DDATABASE_BACKEND=${defaultDriver}"
> +  ];

Good point!
