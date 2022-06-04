From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krita: 5.0.2 -> 5.0.6, fix python plugin and dependencies
Date: Sat, 04 Jun 2022 00:47:17 +0000
Message-ID: <174101.rc889426132@nixpkgs.nixlore.dev>
In-Reply-To: <174101.rc889243081@nixpkgs.nixlore.dev>
References: <174101@nixpkgs.nixlore.dev> <174101.rc889243081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174101#discussion_r889426132
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/generic.nix b/pkgs/applications/graphics/krita/generic.nix
> @@ -23,20 +23,30 @@ mkDerivation rec {
> [...]
> +  # Krita runs custom python scripts in CMake with custom PYTHONPATH which krita determined in their CMake script.
> +  # Patch the PYTHONPATH out so python scripts can import sip successfully.
> +  prePatch = let pythonPath = python3Packages.makePythonPath [ python3Packages.sip python3Packages.setuptools ];
> +             in ''
> +      substituteInPlace cmake/modules/FindSIP.cmake \
> +              --replace 'PYTHONPATH=''${_sip_python_path}' 'PYTHONPATH=${pythonPath}'
> +      substituteInPlace cmake/modules/SIPMacros.cmake \
> +              --replace 'PYTHONPATH=''${_krita_python_path}' 'PYTHONPATH=${pythonPath}'

Done. Thanks!
