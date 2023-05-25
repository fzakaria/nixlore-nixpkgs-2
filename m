From: "MOZGIII" <MOZGIII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kernelTarget` attr is ignored in `buildKernel` (linux)
Date: Thu, 25 May 2023 22:46:13 +0000
Message-ID: <234084.c1563600163@nixpkgs.nixlore.dev>
In-Reply-To: <234084@nixpkgs.nixlore.dev>
References: <234084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234084#issuecomment-1563600163
X-GitHub-Login: MOZGIII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no such attribute in the kernel derivation. The only mention of kernelTarget in Nixpkgs is an attribute of the *kernel config file*. It deosn't seem to do anything and can probably be removed.

Right, that's what I meant, it is just declared inline within the definition of `buildKernel` fn.

If you can confirm it doesn't do anything, I'd send a PR to remove it, as it surely is confusing.

> If you want to build a kernel with a custom target, that's a property of the platform being built for, so you should set linux-kernel.target in localSystem or crossSystem appropriately when you import Nixpkgs.

Got it! This is a bit more complicated than I expected as it seems I have rewire how the nixpkgs are used in my setup. My understanding is that I'll have to import a second instance of nixpkgs with a cross-build (even though it's not really a cross-build in a usual sense) and set the target settings on that. This seems like it would work, as long as nixpkgs itself is really pure, and doesn't pollute the global environment.

Thank you for the tip!
