From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 09 Nov 2023 10:38:07 +0000
Message-ID: <256230.rc1387813316@nixpkgs.nixlore.dev>
In-Reply-To: <256230.patch.39f33456e444@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.patch.39f33456e444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1387813316
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/test-cuda.nix b/pkgs/development/python-modules/torch/test-cuda.nix
> @@ -0,0 +1,22 @@
> [...]
> +, torch
> +}:
> +
> +runCommandNoCC "pynvml-gpu-test"
> +{
> +  nativeBuildInputs = [
> +    (python.withPackages (_: [ torch ]))
> +  ];

Seeing as we can use ``runCommand`` with this, it also seems to be possible to script together a test that can have acceptable failure conditions.
This is important to me because ``rsmitst`` from ``rocm-smi`` requires root, which we obviously do not want to give. I did test out a root-allowing variant with ``makeImpureTest``, but I don't prefer it.
I think the approach with this PR is superior, and more streamlined.
