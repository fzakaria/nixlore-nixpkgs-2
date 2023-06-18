From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.python-utils: 3.5.2 -> 3.6.0
Date: Sun, 18 Jun 2023 10:33:15 +0000
Message-ID: <238180.rc1233249695@nixpkgs.nixlore.dev>
In-Reply-To: <238180.patch.5850ef20c32e@nixpkgs.nixlore.dev>
References: <238180@nixpkgs.nixlore.dev> <238180.patch.5850ef20c32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238180#discussion_r1233249695
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-utils/default.nix b/pkgs/development/python-modules/python-utils/default.nix
> @@ -40,6 +41,10 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ] ++ passthru.optional-dependencies.loguru;
>  
> +  propagatedBuildInputs = [
> +    typing-extensions
> +  ];

Can you move that above the optional-dependencies? Makes more sense to have it there, because both are dependencies.
