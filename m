From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxp: 1.23.0 -> 1.27.0
Date: Thu, 02 Feb 2023 14:05:50 +0000
Message-ID: <213891.rc1094575774@nixpkgs.nixlore.dev>
In-Reply-To: <213891.patch.c4c744db91b7@nixpkgs.nixlore.dev>
References: <213891@nixpkgs.nixlore.dev> <213891.patch.c4c744db91b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213891#discussion_r1094575774
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libtmux/default.nix b/pkgs/development/python-modules/libtmux/default.nix
> @@ -32,12 +33,16 @@ buildPythonPackage rec {
> [...]
>      pytestCheckHook
>    ];
>  
>    pytestFlagsArray = [
>      "tests"
> +
> +    # Fail with: 'no server running on /tmp/tmux-1000/libtmux_test8sorutj1'.
> +    "-k 'not test_new_session_width_height'"

Consider using `disabledTests` and `disabledTestPaths` from pytestCheckHook, it's cleaner:
https://nixos.org/manual/nixpkgs/stable/#python
(17.27.1.2.5. Using pytestCheckHook)
