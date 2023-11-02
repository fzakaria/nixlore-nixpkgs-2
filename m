From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 02 Nov 2023 01:52:00 +0000
Message-ID: <256230.rc1379496125@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1377547172@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1377547172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1379496125
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/test-cuda.nix b/pkgs/development/python-modules/torch/test-cuda.nix
> @@ -0,0 +1,22 @@
> [...]
> +  requiredSystemFeatures = [
> +    "cuda"
> +  ];
> +} ''
> +  python3 << EOF
> +  import torch
> +  assert torch.cuda.is_available()
> +  print(f"{torch.cuda.is_available()=}")

Ah, I see what you're saying -- that's okay then
