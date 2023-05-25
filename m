From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kernelTarget` attr is ignored in `buildKernel` (linux)
Date: Thu, 25 May 2023 22:57:02 +0000
Message-ID: <234084.c1563607661@nixpkgs.nixlore.dev>
In-Reply-To: <234084@nixpkgs.nixlore.dev>
References: <234084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234084#issuecomment-1563607661
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got it! This is a bit more complicated than I expected as it seems I have rewire how the nixpkgs are used in my setup. My understanding is that I'll have to import a second instance of nixpkgs with a cross-build (even though it's not really a cross-build in a usual sense) and set the target settings on that. This seems like it would work, as long as nixpkgs itself is really pure, and doesn't pollute the global environment.

Unless you want to build multiple different kernels with different
targets, you can just override localSystem on the Nixpkgs you're already
importing, avoiding both cross compilation and multiple Nixpkgs instances.
