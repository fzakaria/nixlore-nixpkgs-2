From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.geonames: init at 0.3.0
Date: Tue, 11 Jul 2023 09:34:31 +0000
Message-ID: <241259.rc1259477044@nixpkgs.nixlore.dev>
In-Reply-To: <241259.rc1253831261@nixpkgs.nixlore.dev>
References: <241259@nixpkgs.nixlore.dev> <241259.rc1253831261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241259#discussion_r1259477044
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/geonames/default.nix b/pkgs/desktops/lomiri/development/geonames/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    "-DWANT_DOC=${lib.boolToString withDocumentation}"
> +    "-DWANT_DEMO=${lib.boolToString withExamples}"
> +    "-DWANT_TESTS=${lib.boolToString finalAttrs.doCheck}"
> +    # Keeps finding & using glib-compile-resources from buildInputs otherwise
> +    "-DCMAKE_PROGRAM_PATH=${lib.makeBinPath [ buildPackages.glib.dev ]}"

```bash
[nix-shell:~/.cache/nixpkgs-review/pr-241259/nixpkgs]$ git diff

pkgs/desktops/lomiri/development/geonames/default.nix
─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

───────────────────────────────────────┐
85: stdenv.mkDerivation (finalAttrs: { │
───────────────────────────────────────┘
    "-DWANT_DEMO=${lib.boolToString withExamples}"
    "-DWANT_TESTS=${lib.boolToString finalAttrs.doCheck}"
    # Keeps finding & using glib-compile-resources from buildInputs otherwise
    "-DCMAKE_PROGRAM_PATH=${lib.makeBinPath [ buildPackages.glib.dev ]}"
    #"-DCMAKE_PROGRAM_PATH=${lib.makeBinPath [ buildPackages.glib.dev ]}"
  ];

  preInstall = lib.optionalString withDocumentation ''

[nix-shell:~/.cache/nixpkgs-review/pr-241259/nixpkgs]$ nix-build -A lomiri.geonames --argstr crossSystem riscv64-linux
/nix/store/3m45psnzk57q55zy8xgwd2q449a4jahq-geonames-riscv64-unknown-linux-gnu-0.3.0

```

Unable to reproduce build failure
