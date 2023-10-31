From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 31 Oct 2023 17:04:08 +0000
Message-ID: <256230.rc1377912849@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1377547172@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1377547172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1377912849
X-GitHub-Login: SomeoneSerge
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

I think that's what I did in the beginning and then swapped it because when `is_available()=False` you see the message twice: once from the print, once from assert
