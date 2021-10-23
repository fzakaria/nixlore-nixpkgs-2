From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-compute-runtime and intel-ocl are broken
Date: Sat, 23 Oct 2021 20:37:50 +0000
Message-ID: <131817.c950212005@nixpkgs.nixlore.dev>
In-Reply-To: <131817@nixpkgs.nixlore.dev>
References: <131817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131817#issuecomment-950212005
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have the same issue. The problem is that opencl does not look in the right directory. stracing `clinfo` shows that it looks in `/etc/OpenCL/vendors` while this is not correct for nixos. It should be looking in `/run/opengl-driver/etc/OpenCL/vendors`. A workaround is to set the `OCL_ICD_VENDORS` environment variable to `/run/opengl-driver/etc/OpenCL/vendors`.

As part of https://github.com/NixOS/nixpkgs/issues/142566 I tried to look into why this is happening but I couldn't see anything weird.
