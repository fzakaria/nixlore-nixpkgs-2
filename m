From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianotrans: Use torch-bin on darwin
Date: Tue, 07 Mar 2023 02:12:56 +0000
Message-ID: <219104.c1457392557@nixpkgs.nixlore.dev>
In-Reply-To: <219104@nixpkgs.nixlore.dev>
References: <219104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219104#issuecomment-1457392557
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow, that difference is striking. Is it only reproducible on darwin?

@mweinelt I think so. I believe some important build flags or deps are missing on nixpkgs built darwin torch.

> @azuwis are you running an intel machine?

@SomeoneSerge No, the results in the OP is on M1 Mac.

In https://github.com/NixOS/nixpkgs/pull/219104#issuecomment-1456940784, cuda is enabled in the 2nd test, so it's much faster.

I think you can also enable cuda using:

```
nix-shell -p '(pianotrans.override { python3 = python3.override { packageOverrides = self: super: { torch = super.torchWithCuda; }; }; })'  --command "pianotrans cut_liszt.opus"
```

But I don't have a nvidia card to test.

You can use:

```
CUDA_VISIBLE_DEVICES=-1 nix-shell -p '(pianotrans.override { python3 = python3.override { packageOverrides = self: super: { torch = super.torch-bin; }; }; })'  --command "pianotrans cut_liszt.opus"
```

to test torch-bin but disable cuda.
