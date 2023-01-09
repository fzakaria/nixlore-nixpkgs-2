From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: fix cross compilation
Date: Mon, 09 Jan 2023 21:06:22 +0000
Message-ID: <209622.rc1065107409@nixpkgs.nixlore.dev>
In-Reply-To: <209622.rc1065070492@nixpkgs.nixlore.dev>
References: <209622@nixpkgs.nixlore.dev> <209622.rc1065070492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209622#discussion_r1065107409
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -344,6 +344,8 @@ in with passthru; stdenv.mkDerivation {
>      "ac_cv_computed_gotos=yes"
>      "ac_cv_file__dev_ptmx=yes"
>      "ac_cv_file__dev_ptc=yes"
> +  ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform && pythonAtLeast "3.11") [
> +    "--with-build-python=${pythonForBuildInterpreter}"

This flag is new in python 3.11, but the requirement seems to exist long ago.
