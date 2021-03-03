From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on OpenCL render
Date: Wed, 03 Mar 2021 07:54:49 +0000
Message-ID: <97401.c789516544@nixpkgs.nixlore.dev>
In-Reply-To: <97401@nixpkgs.nixlore.dev>
References: <97401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97401#issuecomment-789516544
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that upstream now explicitly states that ROCm is only for headless deployments:

https://github.com/RadeonOpenCompute/ROCm/commit/6fb55e6f459ca2bcddba6c9b7ac39345fa7a51b7

Given the risks of compiling Mesa against a vendor fork (we get to fix any bugs), I think that we should just document this in the AMD -> OpenCL section of the manual and leave it at that. Do you agree @acowley ?

Given this and the lack of RDNA support, I guess the future of OpenCL for GUI apps is with Mesa's Clover.
