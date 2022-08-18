From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.xdis: Fix build
Date: Thu, 18 Aug 2022 21:25:23 +0000
Message-ID: <187285.rc949615845@nixpkgs.nixlore.dev>
In-Reply-To: <187285.patch.fc6b3c45d5b8@nixpkgs.nixlore.dev>
References: <187285@nixpkgs.nixlore.dev> <187285.patch.fc6b3c45d5b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187285#discussion_r949615845
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
> @@ -35,20 +41,26 @@ buildPythonPackage rec {
> [...]
> -    # Our Python release is not in the test matrix
>      "test_unit/test_disasm.py"
>    ];
>  
>    disabledTests = [
> +    # AssertionError: events did not match expectation
>      "test_big_linenos"
> +    # AssertionError: False is not true : PYTHON VERSION 4.0 is not in magic.magics.keys

These aren't great excuses for why it's ok to disable some tests, but I realize you're not the one disabling them.
