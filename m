From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qutip: init at 4.6.2
Date: Mon, 01 Nov 2021 14:13:05 +0000
Message-ID: <144102.rc740242825@nixpkgs.nixlore.dev>
In-Reply-To: <144102.patch.906f63375853@nixpkgs.nixlore.dev>
References: <144102@nixpkgs.nixlore.dev> <144102.patch.906f63375853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144102#discussion_r740242825
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
> @@ -0,0 +1,57 @@
> +{ lib, fetchFromGitHub, python3Packages }:

```suggestion
{ lib, fetchFromGitHub, buildPythonPackage, packaging, numpy, cython, scipy, matplotlib, pytest, pytest-rerunfailures }:
```
Passing the entire python package set as dependencies make the override mechanism more difficult to use, e.g. you can't simpy 
```
qutip = qutip.override { numpy = myNumpy };
```
