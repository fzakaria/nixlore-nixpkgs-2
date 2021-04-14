From: "petrosagg" <petrosagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materialize: init at 0.7.1
Date: Wed, 14 Apr 2021 16:19:58 +0000
Message-ID: <118685.rc613392780@nixpkgs.nixlore.dev>
In-Reply-To: <118685.rc613380668@nixpkgs.nixlore.dev>
References: <118685@nixpkgs.nixlore.dev> <118685.rc613380668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118685#discussion_r613392780
X-GitHub-Login: petrosagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    "--skip test_client_errors"
> +    "--skip test_no_block"
> +  ];
> +
> +  postPatch = ''
> +    ${lib.concatStringsSep "\n" (map fetchNpmPackage npmPackages)}
> +    substituteInPlace ./misc/dist/materialized.service --replace /usr/bin $out/bin
> +    substituteInPlace ./misc/dist/materialized.service --replace _Materialize root

fixed
