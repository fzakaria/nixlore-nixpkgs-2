From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken kernels cannot be "unbroken" with overlays.
Date: Sun, 14 Nov 2021 04:03:03 +0000
Message-ID: <145307.c968201899@nixpkgs.nixlore.dev>
In-Reply-To: <145307@nixpkgs.nixlore.dev>
References: <145307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145307#issuecomment-968201899
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin The problem is that I need to override `linux_testing_bcachefs` because the bcachefs module has `boot.kernelPackages` hard coded to that. If I try the above it throws an error message.

Specifying `mkForce 0 customKernelPkg` seems to fix the error, but that seems kinda hacky?

Upon further inspection, `linux_5_15` isn't exported by nixpkgs, `linux_latest.version` shows v5.15.1.
