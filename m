From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cupy: fix broken
Date: Wed, 30 Mar 2022 00:57:51 +0000
Message-ID: <166276.c1082509754@nixpkgs.nixlore.dev>
In-Reply-To: <166276@nixpkgs.nixlore.dev>
References: <166276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166276#issuecomment-1082509754
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it's rather that we have checked https://github.com/NixOS/nixpkgs/pull/164338 un-thoroughly: we agreed to mark the new cudnn as broken for cudatoolkit_11_6 (it wasn't listed as supported on nvidia website), but we let the ~~default `cudnn`~~ `cudnn_8_3_cudatoolkit_11` slip to still use that

We should should either test and un-break the new cudnn for the latest cudatoolkit (works fine in archlinux), or

```diff
- cudnn_8_3_cudatoolkit_11 = cudnn_8_3_cudatoolkit_10_2.override { cudatoolkit = cudatoolkit_11; };
+ cudnn_8_3_cudatoolkit_11 = cudnn_8_3_cudatoolkit_10_2.override { cudatoolkit = cudatoolkit_11_5; };
```
