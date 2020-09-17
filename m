From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.word2vec: fix build
Date: Thu, 17 Sep 2020 22:14:49 +0000
Message-ID: <98143.rc490591772@nixpkgs.nixlore.dev>
In-Reply-To: <98143.rc490487822@nixpkgs.nixlore.dev>
References: <98143@nixpkgs.nixlore.dev> <98143.rc490487822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98143#discussion_r490591772
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/word2vec/default.nix b/pkgs/development/python-modules/word2vec/default.nix
> @@ -19,12 +20,12 @@ buildPythonPackage rec {
> [...]
>    propagatedBuildInputs = [ cython numpy scikitlearn six ];
>  
> -  checkPhase = ''
> -   cd word2vec/tests;
> -    ${python.interpreter} test_word2vec.py
> -  '';
> +  # Checks require test data that needs to be downloaded separately
> +  doCheck = false;

And a 33K test file would almost definitely be a no-go. We're even trying to keep patch files out of the repo these days.
