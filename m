From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] folly: 2023.02.27.00 -> 2024.01.08.00
Date: Sun, 14 Jan 2024 22:56:34 +0000
Message-ID: <258942.c1891100957@nixpkgs.nixlore.dev>
In-Reply-To: <258942@nixpkgs.nixlore.dev>
References: <258942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258942#issuecomment-1891100957
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: building of '/nix/store/v24bxnbqhaa03d21y34yxq4sr7dgsr2x-llvm-16.0.6.drv^lib,out' from .drv file timed out after 3600 seconds

I don't think that's unexpected for llvm to take a long time, but we're rebuilding it... because of staging? The build works just fine for me when rebased on master. (unless it's broken on x86_64 only - could you post the log in that case, please?)

The architecture can probably go since https://github.com/facebook/folly/commit/0e753e5bd1780208173e832181faf205d093cc4a was merged.

Will this cache llvm? 🤔 
@ofborg build llvm_16
