From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Tue, 10 Oct 2023 19:12:58 +0000
Message-ID: <258328.c1756076004@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#issuecomment-1756076004
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I rebuilt `rocmPackages.llvm.clang-unwrapped` and inspected to make sure it was indeed being built with `-O3`.
> 
> Maybe the build for `rocsolver` really is just insanely slow, it's been 1h20m on a 192 core/1TB RAM EPYC machine.

``rocSolver`` and a couple other builds are insanely slow, especially for linking.
I haven't found anything I can do about it.
AFAIK, because I've looked at every cmake file, every build is by default, release already.
``flang`` and ``libclc`` are broken, see the opening comment.
Forgot to add ``rdc`` to the opening comment, but it's broken for now too.
