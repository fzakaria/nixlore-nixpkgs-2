From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldc 1.24.0 has stopped building on nixpkgs unstable
Date: Wed, 03 Mar 2021 16:30:24 +0000
Message-ID: <114875.c789848963@nixpkgs.nixlore.dev>
In-Reply-To: <114875@nixpkgs.nixlore.dev>
References: <114875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114875#issuecomment-789848963
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is because ldc 1.24.0 (which is out of date btw) does not support LLVM 11.1. Bisecting nixpkgs shows an update to LLVM 11.1.0 (commit 63037b0348f23551639051282453dc02189c1d68, PR #110631) causes this, which I think confirms it. Note that v1.25.0+ (release notes [here](https://github.com/ldc-developers/ldc/releases)) explicitly adds this support for the newer LLVM.

I did try updating ldc to 1.25.1, but using `nixpkgs-review wip` I found that this causes dmd (and a handful of other packages) to fail. dmd also happens to be out of date on nixpkgs, but there are several patches applied to it that I'm not sure how to deal with for the latest version.

cc @ThomasMader @lionello here for dmd as well as ldc.
