From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chia-blockchain
Date: Sun, 02 May 2021 11:18:01 +0000
Message-ID: <121492.c830793034@nixpkgs.nixlore.dev>
In-Reply-To: <121492@nixpkgs.nixlore.dev>
References: <121492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121492#issuecomment-830793034
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chia has quite a few of its own libraries that would need to be packaged too.

Code that would get you to the phase which needs those libs:

```Nix
{ lib, buildPythonApplication, fetchFromGitHub, python3Packages, git }:

buildPythonApplication rec {
  pname = "chia";
  version = "1.1.3";

  src = fetchFromGitHub {
    owner = "Chia-Network";
    repo = "chia-blockchain";
    rev = version;
    sha256 = "13562rc4l5j81kwbs96vrzk1d2sf5f6m40iy2zvlnmzs741z4msq";
    fetchSubmodules = true;
    leaveDotGit = true; # Needed for version detection
  };

  nativeBuildInputs = with python3Packages; [
    setuptools_scm

    git # Needed for version detection
  ];

  meta = with lib; {
    homepage = "https://www.chia.net/";
    description = "Chia is a modern cryptocurrency built from scratch, designed to be efficient, decentralized, and secure.";
    license = with licenses; [ asl20 ];
    maintainers = with maintainers; [ atemu ];
    platforms = platforms.all;
  };
}
```
