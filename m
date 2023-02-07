From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.python310Packages.ifcopenshell: Out-of-date 210410 -> Latest Version.
Date: Tue, 07 Feb 2023 06:52:37 +0000
Message-ID: <188049.c1420281491@nixpkgs.nixlore.dev>
In-Reply-To: <188049@nixpkgs.nixlore.dev>
References: <188049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188049#issuecomment-1420281491
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    ifcopenshell = with pkgs; with pkgs.python3Packages; buildPythonPackage rec {
      pname = "ifcopenshell";
      version = "0.7.0-221014";
      format = "wheel";
      disabled = pythonOlder "3.9";
      # src = inputs.ifcopenshell;
      src = fetchPypi ({
        pname = "ifcopenshell";
        inherit version format;
        dist = "py310";
        python = "py310";
      } // (if stdenv.isDarwin then {
        platform = "macosx_10_15_x86_64";
        sha256 = "sha256-bsWXS2Y9+e8572q8KClNOKTKljZqq+ugj8uSFld8IlA=";
      } else {
        platform = "manylinux1_x86_64";
        sha256 = "sha256-01S8HCULx58l9JdBLrVUaRgbEkbj9MfQ4dp11KUX8YM=";
      }));
      nativeBuildInputs = if stdenv.isDarwin then [] else [
        pam gcc wrapGAppsHook
        stdenv.cc.cc.lib autoPatchelfHook glibc
      ];
      buildInputs = nativeBuildInputs;
      pythonImportsCheck = [ "ifcopenshell" ];                  
    };

Some credible sources...
  I would like to change it to flake inputs.
