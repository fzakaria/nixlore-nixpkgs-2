From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 09 Nov 2023 11:13:57 +0000
Message-ID: <256230.rc1387855131@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1387813316@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1387813316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1387855131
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

That would be ideal, since we could just mock root in the VM and not actually have to give the nix builder real root access to the host.
