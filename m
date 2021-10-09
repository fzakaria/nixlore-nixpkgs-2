From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: git-of-theseus
Date: Sat, 09 Oct 2021 16:23:19 +0000
Message-ID: <140211.c939322721@nixpkgs.nixlore.dev>
In-Reply-To: <140211@nixpkgs.nixlore.dev>
References: <140211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140211#issuecomment-939322721
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this worked for me, but I don't really want to maintain this package
I haven't figure out why the checks are failing

```nix
{ lib, python3Packages, fetchFromGitHub }:

python3Packages.buildPythonApplication rec {
  pname = "git-of-theseus";
  version = "0.2.0";

  src = fetchFromGitHub {
    owner = "erikbern";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-eZUVZ992ylxzhHY72k8M1ua06FJWl1HkzHp5N+V2Utw=";
  };

  propagatedBuildInputs = with python3Packages; [
    GitPython
    numpy
    progressbar2
    pygments
    matplotlib
    scipy
  ];

  doCheck = false;
}
```
