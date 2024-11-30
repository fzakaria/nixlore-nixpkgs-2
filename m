From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beeref: init at 0.2.0, python3Packages.rectangle-packer: init at 2.0.1
Date: Sat, 30 Nov 2024 20:40:20 +0000
Message-ID: <195301.rc1864491628@nixpkgs.nixlore.dev>
In-Reply-To: <195301.patch.d14405d54358@nixpkgs.nixlore.dev>
References: <195301@nixpkgs.nixlore.dev> <195301.patch.d14405d54358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195301#discussion_r1864491628
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/beeref/default.nix b/pkgs/applications/graphics/beeref/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    sha256 = "sha256-zlb+ukPMoahwQTCWq2sq5dQveqLQLtn3pKuq+0AIqho=";
> +  };
> +
> +  prePatch = ''
> +    # Relax install dependency requirements
> +    substituteInPlace setup.py \
> +      --replace "pyQt6>=6.1,<=6.1.1" "pyQt6" \
> +      --replace "pyQt6-Qt6>=6.1,<=6.1.1" ""

```suggestion
with python3Packages;
buildPythonApplication rec {
  pname = "beeref";
  version = "0.3.3";

  src = fetchFromGitHub {
    owner = "rbreu";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-GtxiJKj3tlzI1kVXzJg0LNAUcodXSna17ZvAtsAEH4M=";
  };

  prePatch = ''
    # Relax install dependency requirements
    substituteInPlace setup.py \
      --replace "pyQt6>=6.5.0,<=6.6.1" "pyQt6" \
      --replace "pyQt6-Qt6>=6.5.0,<=6.6.1" ""

```
