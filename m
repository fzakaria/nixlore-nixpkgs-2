From: "PlushBeaver" <PlushBeaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catboost: init at 0.24.4
Date: Sat, 02 Jan 2021 11:11:15 +0000
Message-ID: <108186.rc550871001@nixpkgs.nixlore.dev>
In-Reply-To: <108186.rc550836017@nixpkgs.nixlore.dev>
References: <108186@nixpkgs.nixlore.dev> <108186.rc550836017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108186#discussion_r550871001
X-GitHub-Login: PlushBeaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/nix-support.patch b/pkgs/development/python-modules/catboost/nix-support.patch
> @@ -0,0 +1,124 @@
> [...]
> ++        makefile = 'python{}.{}CLANG7-LINUX-X86_64.makefile'.format(python_version()[0], 'CUDA.' if self.with_cuda else '')
> +         make_cmd = [
> +             'make', '-f', '../../make/' + makefile,
> +-            'CC=clang-5.0',
> +-            'CXX=clang++-5.0',
> ++            'CC=clang',
> ++            'CXX=clang++',
> ++            'PYTHON=python2',

Python 2 is required for build scripts, they fail with Python 3. CatBoost itself can build for 2 & 3, but pyrsistent-0.17.3 not supported for interpreter python2.7 (pandas dependency).
