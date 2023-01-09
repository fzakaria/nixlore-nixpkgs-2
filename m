From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: fix cross compilation
Date: Mon, 09 Jan 2023 20:19:00 +0000
Message-ID: <209622.rc1065070492@nixpkgs.nixlore.dev>
In-Reply-To: <209622.patch.f742c6d4436c@nixpkgs.nixlore.dev>
References: <209622@nixpkgs.nixlore.dev> <209622.patch.f742c6d4436c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209622#discussion_r1065070492
X-GitHub-Login: Mindavi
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

Meh, python needs python when cross-compiling? :(
