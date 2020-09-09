From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on OpenCL render
Date: Wed, 09 Sep 2020 06:12:41 +0000
Message-ID: <97401.c689330480@nixpkgs.nixlore.dev>
In-Reply-To: <97401@nixpkgs.nixlore.dev>
References: <97401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97401#issuecomment-689330480
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also reproduce the problem on a RX580.

Here somebody has the same issue, with a plausible explanation:

https://github.com/RadeonOpenCompute/ROCm/issues/992

The conclusion there is that it occurs when two different LLVM versions are used in a process. Which would be the case here, since Blender uses OpenGL.

Currently our Mesa is still on LLVM 9, whereas ROCm uses LLVM 11.
