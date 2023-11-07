From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add wireguard to boot kernel modules
Date: Tue, 07 Nov 2023 07:32:48 +0000
Message-ID: <254259.c1797954483@nixpkgs.nixlore.dev>
In-Reply-To: <254259@nixpkgs.nixlore.dev>
References: <254259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254259#issuecomment-1797954483
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Is there a downside to always loading the kernel module?

The only thing I can think of is that from a system loading perspective, dynamically loading might be more optimal (less peak load). But I don't think that matters.

But I think it's odd that the PR message and git commit message both says "[...] if security.lockKernelModules is true", whereas the patch does it conditionally.

After reading `man configuration.nix` about `security.lockKernelModules`, it basically says to move modules to `boot.kernelModules.`, so I'm fine either way (conditional or not).
