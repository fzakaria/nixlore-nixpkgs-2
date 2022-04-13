From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-03-30
Date: Wed, 13 Apr 2022 20:34:25 +0000
Message-ID: <166489.rc849877214@nixpkgs.nixlore.dev>
In-Reply-To: <166489.rc849876217@nixpkgs.nixlore.dev>
References: <166489@nixpkgs.nixlore.dev> <166489.rc849876217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166489#discussion_r849877214
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
> @@ -74,6 +75,9 @@ buildPythonPackage rec {
>    disabledTests = lib.optionals stdenv.isDarwin [
>      "test_parallel_execution"
>      "test_py3k_jobs_option"
> +  ] ++ lib.optionals (pythonAtLeast "3.10") [
> +    # https://github.com/PyCQA/pylint/issues/6296
> +    "test_functional"

Yep, I have that already fixed up locally, will be part of the next push.
