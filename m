From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.detect-secrets: fix several disabled tests and build on darwin
Date: Tue, 23 Nov 2021 19:49:12 +0000
Message-ID: <147155.rc755456070@nixpkgs.nixlore.dev>
In-Reply-To: <147155.patch.29185d80e986@nixpkgs.nixlore.dev>
References: <147155@nixpkgs.nixlore.dev> <147155.patch.29185d80e986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147155#discussion_r755456070
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detect-secrets/default.nix b/pkgs/development/python-modules/detect-secrets/default.nix
> @@ -36,6 +38,7 @@ buildPythonPackage rec {
>      pytestCheckHook
>      responses
>      unidiff
> +    pkgs.gitMinimal

Open question - is it better to require `pkgs` to pull in non-python dependencies or just accept a `git` arg and explicitly set it in the `python-packages.nix` call?
