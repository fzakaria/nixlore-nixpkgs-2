From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS always imports all modules
Date: Wed, 14 Oct 2026 07:51:57 +0000
Message-ID: <137168.c6163604402@nixpkgs.nixlore.dev>
In-Reply-To: <137168@nixpkgs.nixlore.dev>
References: <137168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137168#issuecomment-6163604402
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been experimenting with giving the NixOS modules in nixpkgs accurate `imports` (making each module import the modules that declare options it refers to). I generated a small static analysis tool to help with this using an LLM. As it turns out, module eval with the "standard" NixOS module list actually fails if you do this, but it is fixable with a few tweaks and optimizations.

What breaks:

- Circular module imports (which would occur when there are circular references) cause an infinite recursion and eventually a stack overflow.
- Even without circular imports, a dense import graph can spend gigabytes of extra memory during evaluation, which can cause an OOM.
- The NixOS manual. Because lazy and eager modules end up importing each other, the distinction between them is muddied, which breaks manual generation.

It seems like most of the dysfunction originates in the process of gathering up `disabledModules` in `collectStructuredModules`. Fixing that to avoid visiting the same module multiple times drastically reduces the time and memory cost of the evaluation, and allows evaluation to complete with a seemingly-equivalent result (evidence: a small NixOS system evaluation came out the same with roughly equivalent eval performance metrics).

What do we think about starting to fill in these "missing" imports? If it seems like a desirable thing, I can start making pull requests in this direction, starting with the module eval and NixOS manual generation fixes.
