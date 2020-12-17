From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2020.Q4.6: Internal compiler error
Date: Thu, 17 Dec 2020 10:35:27 +0000
Message-ID: <107017.c747356496@nixpkgs.nixlore.dev>
In-Reply-To: <107017@nixpkgs.nixlore.dev>
References: <107017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107017#issuecomment-747356496
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pointing put the obvious: segmentation faults can also be caused by faulty memory (or overheating).

Segfaults can also happen in low-memory situations, especially overcommit disabled, since `malloc` could return `NULL`. If the result of `malloc` is not checked, this could result in a null pointer dereference. Though, with overcommit, it is probably far more likely that the OOM killer kicks in. Just wanted to mention this, building compiling LLVM (which happens as part of building `amdvlk`) can take quite a bit of memory on many-core machines.
