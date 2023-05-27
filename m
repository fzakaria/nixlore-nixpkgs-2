From: "adambrangenberg" <adambrangenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request and Build Failure: tube-converter
Date: Sat, 27 May 2023 08:06:54 +0000
Message-ID: <234374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234374
X-GitHub-Login: adambrangenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Get video and audio from the web 

It's a GTK App written in .NET to download Videos, etc from the Internet. I tried building it myself, but it failes saying `xbuild tool is deprecated and will be removed in future updates, use msbuild instead` even though I was using msbuild. My default.nix is below :)

**Metadata**

* homepage URL:
* source URL: https://github.com/NickvisionApps/TubeConverter
* license: mit
* platforms: linux (maybe others too, didn't test)

```nix
{ lib
, stdenv
, fetchFromGitHub
, buildDotnetPackage
, dotnetPackages
, pkg-config
, msbuild
}:

buildDotnetPackage rec {
  pname = "TubeConverter";
  version = "2023.5.0";

  src = fetchFromGitHub {
    owner = "NickvisionApps";
    repo = pname;
    rev = "${version}";
    sha256 = "sha256-HrqRKgNGbIFNwOIlQotmuRuISCiepDJlN6s5GpNFqtg=";
  };

  msBuildFiles = [
    "NickvisionTubeConverter.Shared/NickvisionTubeConverter.Shared.csproj"
    "NickvisionTubeConverter.GNOME/NickvisionTubeConverter.GNOME.csproj"
  ];

  nativeBuildInputs = [
    pkg-config
    msbuild
  ];

  msBuildFlags = [
    "/p:Configuration=Release"
  ];

#  buildInputs = [
 # ];

  propagatedBuildInputs = [
  ];

  checkInputs = [
    dotnetPackages.NUnit
    dotnetPackages.NUnitRunners
  ];

  meta = with lib; {
    homepage = "https://github.com/NickvisionApps/TubeConverter";
    description = "Get video and audio from the web";
    license = licenses.mit;
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234374
