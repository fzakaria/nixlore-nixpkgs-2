From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writePSQLFile: init
Date: Fri, 16 Sep 2022 09:22:44 +0000
Message-ID: <191090.rc972826467@nixpkgs.nixlore.dev>
In-Reply-To: <191090.patch.f5b69b0b8b47@nixpkgs.nixlore.dev>
References: <191090@nixpkgs.nixlore.dev> <191090.patch.f5b69b0b8b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191090#discussion_r972826467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -250,6 +250,26 @@ rec {
> [...]
> +      name = "${name}.sql";
> +      inherit text;
> +      checkPhase =
> +        ''
> +          runHook preCheck
> +          ${pgformatter}/bin/pg_format "$target"
> +          runHook postCheck
> +        '';

```suggestion
      inherit text;
      checkPhase = ''
        runHook preCheck
        ${buildPackages.pgformatter}/bin/pg_format "$target"
        runHook postCheck
      '';
```
Don't we require nativeBuildInputs (which would require runCommand) to support cross?
