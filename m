From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.spacy: 3.0.5 -> 3.0.6
Date: Tue, 18 May 2021 14:19:02 +0000
Message-ID: <123461.rc634430016@nixpkgs.nixlore.dev>
In-Reply-To: <123461.rc634267157@nixpkgs.nixlore.dev>
References: <123461@nixpkgs.nixlore.dev> <123461.rc634267157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123461#discussion_r634430016
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/srsly/default.nix b/pkgs/development/python-modules/srsly/default.nix
> @@ -13,13 +13,13 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "e29730be53015970e4a59050e8e9f9be44d762108a617df56c9dfc981b515ab7";
> +    hash = "sha256-sPKuwKMp5ufnQqCmDpmnSWjKKb5x81xcTeIh4ygXaSY=";
>    };
>  
>    nativeBuildInputs = [ cython ];

> pytest no longer runs tests. 

The tests are run by `setuptools-check-hook`, pytest is a module dependency for the tests.

> Do the tests now work in the sandbox?

Seems to work now, so I have enabled the tests.

> Also unused input pathlib.

Removed, also the unused dependency `pytz`.
