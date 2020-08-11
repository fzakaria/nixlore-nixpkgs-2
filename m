From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwic: Fix Python wrapping
Date: Tue, 11 Aug 2020 13:52:27 +0000
Message-ID: <95119.r465086081@nixpkgs.nixlore.dev>
In-Reply-To: <95119@nixpkgs.nixlore.dev>
References: <95119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95119#pullrequestreview-465086081
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via ``nix-review``

NOTE: I tried briefly to do a bit more of an overhaul of this package, but it's a little weird in how it repackages python applications, and I wasn't able to get everything working. In my mind, a rework would:

* use ``fetchFromGitHub``
* Run the tests that are included in the directory ./tests

I ran into trouble with the tests, ``pyenchant`` was looking for spell check dictionaries that couldn't be found, and I had trouble figuring out the right directory to link them to.

Here's what I had for future reference.

Reworked mwic packaging
```nix
{ stdenv, fetchFromGitHub, python3Packages }:

stdenv.mkDerivation rec {
  pname = "mwic";
  version = "0.7.8";

  src = fetchFromGitHub {
    owner = "jwilk";
    repo = pname;
    rev = version;
    sha256 = "11h5kf84s3an06dsh06vfw5v6rn1r4mf1md71mf3nnwrfjglrpa3";
  };

  makeFlags=["PREFIX=\${out}"];

  propagatedBuildInputs = with python3Packages; [ pyenchant regex ];

  checkInputs = [
    python3Packages.nose
  ];

  doCheck = true;

  checkPhase = ''
    patchShebangs ./tests/run-tests
    ./tests/run-tests
  '';
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
