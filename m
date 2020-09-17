From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.word2vec: fix build
Date: Thu, 17 Sep 2020 20:24:26 +0000
Message-ID: <98143.rc490540284@nixpkgs.nixlore.dev>
In-Reply-To: <98143.rc490487822@nixpkgs.nixlore.dev>
References: <98143@nixpkgs.nixlore.dev> <98143.rc490487822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98143#discussion_r490540284
X-GitHub-Login: wkral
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

Thanks I didn't know about `pythonImportCheck`.

The only test that was passing ironically was an import check so it didn't seem worth it. However, I tried downloading the support data to see if I could get that to work and it did. My worry with this version, is that hydra may impose some heavy bandwidth costs on a host that I'm unsure is equiped to handle them. Though, it's obviously better for ensuring the package works.

If this version looks good to you I'll squash the commits and push that up. Otherwise I'll just add the `pythonImportCheck`.
