From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antlr4_13: init at 4.13.0 and set as default
Date: Tue, 29 Aug 2023 08:13:44 +0000
Message-ID: <238543.rc1308392286@nixpkgs.nixlore.dev>
In-Reply-To: <238543.patch.061398e5054b@nixpkgs.nixlore.dev>
References: <238543@nixpkgs.nixlore.dev> <238543.patch.061398e5054b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238543#discussion_r1308392286
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/antlr4-python3-runtime/default.nix b/pkgs/development/python-modules/antlr4-python3-runtime/default.nix
> @@ -1,16 +1,24 @@
> [...]
>  
>    sourceRoot = "source/runtime/Python3";
>  
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
>    # in 4.9, test was renamed to tests

I know this is not strictly related to your patch. Could you explain why is this `cd test*` not `cd tests`? Is this expression meant to be compatible with multiple antlr versions? If not, the `asterisk` could be removed.
