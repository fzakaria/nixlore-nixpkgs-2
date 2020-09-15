From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sievelib: fix build by adding patch
Date: Tue, 15 Sep 2020 18:51:51 +0000
Message-ID: <98016.rc488890934@nixpkgs.nixlore.dev>
In-Reply-To: <98016.rc488358109@nixpkgs.nixlore.dev>
References: <98016@nixpkgs.nixlore.dev> <98016.rc488358109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98016#discussion_r488890934
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sievelib/default.nix b/pkgs/development/python-modules/sievelib/default.nix
> @@ -12,9 +12,15 @@ buildPythonPackage rec {
> [...]
>      (fetchpatch {
> +      name = "pip-10-pip-req.patch";
>        url = "https://github.com/tonioo/sievelib/commit/1deef0e2bf039a0e817ea6f19aaf1947dc9fafbc.patch";
>        sha256 = "0vaj73mcij9dism8vfaai82irh8j1b2n8gf9jl1a19d2l26jrflk";
>      })
> +    (fetchpatch {
> +      name = "requirements-in-setup-py.patch";
> +      url = "https://github.com/tonioo/sievelib/pull/73.patch";

if you go to the github commit url, it will point to the containing PR and branches.

My main concern is that if someone were to force push or push to the branch, then the sha will differ and the fetchpatch will fail
