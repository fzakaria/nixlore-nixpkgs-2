From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deepspeech
Date: Fri, 25 Sep 2020 16:12:15 +0000
Message-ID: <98770.c699018434@nixpkgs.nixlore.dev>
In-Reply-To: <98770@nixpkgs.nixlore.dev>
References: <98770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98770#issuecomment-699018434
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already tried this with a local clone of deepspeech:
```
let
  pkgs = import <nixpkgs> {};

  deepspeech = pkgs.python3Packages.buildPythonApplication {
    version = "0.8.2";
    pname = "deepspeech";
    src = ./DeepSpeech;
    propagatedBuildInputs = with pkgs; [ sox ];
    buildInputs = with pkgs; [ sox ];
    checkInputs = with pkgs; [ sox ];
  };      
in deepspeech
```
But I get this error for unknown reasons:
```
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/DeepSpeech/dist /build/DeepSpeech
Processing ./deepspeech_training-0.9.0a10-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement sox (from deepspeech-training==0.9.0a10) (from versions: none)
ERROR: No matching distribution found for sox (from deepspeech-training==0.9.0a10)
```
