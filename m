From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Silent runtime error due to not finding LLVMPolly.so
Date: Sat, 27 Jun 2020 21:36:08 +0000
Message-ID: <89954.c650633216@nixpkgs.nixlore.dev>
In-Reply-To: <89954@nixpkgs.nixlore.dev>
References: <89954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89954#issuecomment-650633216
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an idea what the problem might be, you can test it with the [updated version](https://gist.github.com/DieGoldeneEnte/02a19a22b4986a3ca32a511b9e72ed08) of your nix-file.
It might not fix your problem and will rebuild clang so it will take a while, but it should be the minimum amount of rebuilds to test my hypothesis. What it does is compiling clang with RTTI enabled, so it matches llvm (which also has RTTI enabled).
