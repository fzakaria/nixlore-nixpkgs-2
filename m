From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materialize: init at 0.7.1
Date: Wed, 14 Apr 2021 16:04:00 +0000
Message-ID: <118685.rc613380668@nixpkgs.nixlore.dev>
In-Reply-To: <118685.patch.f8c1312e955a@nixpkgs.nixlore.dev>
References: <118685@nixpkgs.nixlore.dev> <118685.patch.f8c1312e955a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118685#discussion_r613380668
X-GitHub-Login: SuperSandro2000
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

```suggestion
    substituteInPlace ./misc/dist/materialized.service \
      --replace /usr/bin $out/bin \
      --replace _Materialize root
```
