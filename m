From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 17:47:08 +0000
Message-ID: <189539.rc962185458@nixpkgs.nixlore.dev>
In-Reply-To: <189539.r1095544960@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.r1095544960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962185458
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/get-deps.py b/pkgs/build-support/node/build-npm-package/hooks/get-deps.py
> @@ -0,0 +1,14 @@
> +from glob import glob

I think it would be a lot more consistent to do this in bash with `jq`, we really dont need to depend on python for this.

As far as I can tell its not used more than once, so we don't need a seperate derivation for it. The logic can just be written in the phase that needs it.
