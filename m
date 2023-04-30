From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lib4sbom
Date: Sun, 30 Apr 2023 14:08:10 +0000
Message-ID: <228377.c1529033989@nixpkgs.nixlore.dev>
In-Reply-To: <228377@nixpkgs.nixlore.dev>
References: <228377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228377#issuecomment-1529033989
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a generated expression, I can't get the test to pass though.

```nix
{ lib
, buildPythonPackage
, fetchFromGitHub
, pyyaml
, semantic-version
, pytestCheckHook
}:

buildPythonPackage rec {
  pname = "lib4sbom";
  version = "0.3.1";
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "anthonyharrison";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-RfJ7V4VRYlceGl4xlTMmm2kHNtxNryb+JHvZQakkM7w=";
  };

  propagatedBuildInputs = [
    pyyaml
    semantic-version
  ];

  nativeCheckInputs = [
    pytestCheckHook
  ];

  pythonImportsCheck = [ "lib4sbom" ];

  meta = with lib; {
    description = "Library to ingest and generate SBOMs";
    homepage = "https://github.com/anthonyharrison/lib4sbom";
    license = licenses.asl20;
    maintainers = with maintainers; [ ];
  };
}
```
