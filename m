From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 31 Oct 2023 13:04:35 +0000
Message-ID: <256230.rc1377555518@nixpkgs.nixlore.dev>
In-Reply-To: <256230.patch.efd64b5f0b07@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.patch.efd64b5f0b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1377555518
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -99,6 +101,8 @@ in buildPythonPackage {
>  
>    pythonImportsCheck = [ "torch" ];
>  
> +  passthru.tests.cudaAvailable = callPackage ./test-cuda.nix { torch = torch-bin; };

See the comment for `torch`.
