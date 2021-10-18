From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Mon, 18 Oct 2021 13:21:08 +0000
Message-ID: <124378.rc730914863@nixpkgs.nixlore.dev>
In-Reply-To: <124378.rc699984526@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev> <124378.rc699984526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#discussion_r730914863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/generic.nix b/pkgs/servers/sql/cockroachdb/generic.nix
> @@ -0,0 +1,69 @@
> [...]
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [ "-Wno-error=deprecated-copy" "-Wno-error=redundant-move" "-Wno-error=pessimizing-move" ];
> +
> +  inherit nativeBuildInputs buildInputs;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    patchShebangs .
> +    make buildoss

Did you give it a try?

Also we should overwrite the core detection logic.
