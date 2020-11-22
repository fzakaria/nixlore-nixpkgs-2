From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.18.150 -> 1.18.183
Date: Sun, 22 Nov 2020 19:09:01 +0000
Message-ID: <104588.c731819658@nixpkgs.nixlore.dev>
In-Reply-To: <104588@nixpkgs.nixlore.dev>
References: <104588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104588#issuecomment-731819658
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @afreakk for the PR!

`git-remote-codecommit` is checked, because it's using `awscli` as a build input, so changes after this commit.

It fails to build, as two different versions of botocore are pulled in - one through awscli, one as a direct dependency:

![why-depends](https://user-images.githubusercontent.com/183879/99914352-1d9b5800-2cfd-11eb-92e9-c68881815f69.png)
![why-depends2](https://user-images.githubusercontent.com/183879/99914354-20964880-2cfd-11eb-8862-9f6c30520754.png)

We have some tooling checking no two versions of python packages are propagated as dependencies.

Our tooling currently simply propagates python dependencies, and doesn't stop propagating them on `pythonApplication` types of packages (where their binary is called, so it's another python process), or, like here, packages that are even only used in `checkInputs`.

This could be workarounded by ensuring `gitAndTools.git-remote-codecommit` is built with the same botocore version that awscli is built with (probably by exposing it there as a `passthru`, and reusing that here - but in the longer term, we might want to make `pkgs/development/interpreters/python/catch_conflicts/catch_conflicts.py` a bit smarter ;-)

@johbo, @FRidh, what do you think?
