From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gigalixir: init 1.2.3
Date: Thu, 23 Sep 2021 19:34:48 +0000
Message-ID: <139212.rc715095066@nixpkgs.nixlore.dev>
In-Reply-To: <139212.rc715086679@nixpkgs.nixlore.dev>
References: <139212@nixpkgs.nixlore.dev> <139212.rc715086679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139212#discussion_r715095066
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gigalixir/default.nix b/pkgs/development/python-modules/gigalixir/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    httpretty
> +    sure
> +    pytest-runner
> +    pytestCheckHook
> +    git

`git` was required by tests. Otherwise I have to skip 2 tests.

Without `git` errors as: https://termbin.com/pp67

FileNotFoundError: [Errno 2] No such file or directory: 'git'

Name of tests failing:
* test_create_app
* test_set_git_remote

It is not version patch issue. So I guess the use of `git` here seems fine.
