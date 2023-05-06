From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Sat, 06 May 2023 11:18:20 +0000
Message-ID: <223282.c1537119838@nixpkgs.nixlore.dev>
In-Reply-To: <223282@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1537119838
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius thanks for understanding :) And of course thanks for this awesome PR that saved me a lot of work! <3

I wanted to write another comment last week but it looks like I somehow forgot to... :o At least I already mentioned the hard deadline in https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1491875784. But I also wanted to mention that it would be best to merge this as it is anyway since I need to backport LLVM 16 to 22.11 for Chromium (which would likely be way too risky with that common "helper" function). And merging this as it is shouldn't interfere with that common "helper" function as it basically only adds new files and we can simply delete all of `pkgs/development/compilers/llvm/16/` once that abstraction is ready (might just have to consider a few additional patches that got commited in the meantime).

https://hydra.nixos.org/eval/1794582?filter=llvmPackages_16&compare=1794561&full= looks really good (no failures - I only tested Chromium and expected that some LLVM packages might still fail) so I'll try to give backporting a try today (if someone else wants to handle it or help that's of course welcome as well - it should just be as simple as possible / a straightforward backport to get it merged ASAP).

> @primeos @RaitoBezarius thanks for your efforts! Is this planned to be backported to 22.11 or do you aim for 23.05 already?

Yes, I already mentioned it in https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1491875784 ;)
