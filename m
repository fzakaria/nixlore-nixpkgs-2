From: "vgvassilev" <vgvassilev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cling: update to 0.9
Date: Tue, 04 Apr 2023 12:47:40 +0000
Message-ID: <202114.c1495913658@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114#issuecomment-1495913658
X-GitHub-Login: vgvassilev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I work through this I have one question about the LLVM 9 patches: do we need the patched LLVM9 at _runtime_ or only at compile time? I ask because when we packaged Cling 0.7, we were able to use the vanilla LLVM 5.
> 
> I saw in [this change](https://github.com/root-project/root/commit/0cddef5d3562a89fe254e0036bb7d5ca8a5d34d2#diff-e181029772a3e9aeffcda7614c4b0b4af48d409768e3c48b8077f245a78f38c9R348-R372) that we need to point Cling to some modified LLVM header files. Seems like it's just because a certain class member needs to be changed from private to protected. So is that all we need to do, or do we also need to compile the patched LLVM?

I believe you don't need to recompile just for that. Maybe we can somehow patch that only file through the preprocessor or sed?
