From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.black: 20.8b1 -> 21.4b2
Date: Mon, 31 May 2021 11:46:18 +0000
Message-ID: <120684.rc642427841@nixpkgs.nixlore.dev>
In-Reply-To: <120684.rc640602737@nixpkgs.nixlore.dev>
References: <120684@nixpkgs.nixlore.dev> <120684.rc640602737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120684#discussion_r642427841
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -30,19 +31,19 @@ buildPythonPackage rec {
> [...]
> +  checkInputs =  [ pytestCheckHook parameterized ];
>  
>    preCheck = ''
>      export PATH="$PATH:$out/bin"
> +
> +    # The top directory /build matches black's DEFAULT_EXCLUDE regex.
> +    # Make /build the project root for black tests to avoid excluding files.
> +    touch /build/.git

Applied. Thanks.
