From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm_15 (and others)
Date: Wed, 11 Oct 2023 09:45:12 +0000
Message-ID: <260304.c1757282403@nixpkgs.nixlore.dev>
In-Reply-To: <260304@nixpkgs.nixlore.dev>
References: <260304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260304#issuecomment-1757282403
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the information provided, it is very hard to determine what is the root cause, and as a LLVM maintainer, I am not thrilled on adding a hack to support what is usually considered as a anomalous configuration on Linux, a Nix without sandbox.

Nix without sandbox on Darwin works well to the best of my knowledge for LLVM15.

At this point, LLVM maintenance is already an high churn even given the current team size, I am afraid I cannot afford to spend cycles on such configuration that I personally feel unsupported.

An option to disable tests can already be obtained locally by overriding the package doCheck phase. I am not sure how you suggest we detect the presence of sandbox or not in nixpkgs, I am not aware of such a flag and even if such existed, it would create a precedent (?) for Linux we never used.

Otherwise, I would recommend to spend time understanding why the software is misbehaving without the sandbox, which is frankly frightening.
