From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.word2vec: fix build
Date: Thu, 17 Sep 2020 21:58:16 +0000
Message-ID: <98143.rc490585388@nixpkgs.nixlore.dev>
In-Reply-To: <98143.rc490487822@nixpkgs.nixlore.dev>
References: <98143@nixpkgs.nixlore.dev> <98143.rc490487822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98143#discussion_r490585388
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

It's around 30 MiB, but the tests only use a small portion of that, notice the head command. The host is a personal website not a company or institution, which is why I hesitate. I expect the package devepers only really expect people to be downloading it infrequently when they setup the project on their dev machines for the first time.

Do you have some idea how often Hydra would end up downloading it? I don't think it maintains a cache for stuff like that.

Maybe I could just check in the test data file? It's only 100KB zipped it's 33KB. I suppose there are licencing implications with that though.
