From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change default nixpkgs' cudaCapabilities
Date: Tue, 21 Mar 2023 23:13:15 +0000
Message-ID: <221564.c1478714027@nixpkgs.nixlore.dev>
In-Reply-To: <221564@nixpkgs.nixlore.dev>
References: <221564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221564#issuecomment-1478714027
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I have a number of questions,
* What is the motivation for this change? What aspects of the current CUDA experience are we hoping to improve? I'm guessing it's a compute/download thing, but I would argue that UX is more important. Giving users an experience that "just works" should be of paramount importance IMHO. Power users can always build and cache their own packages if necessary.
* We currently have to maintain two flavors of packages: `cudaSupport = false` and `= true`. IIUC this suggestion would result in us having to support 1 + N flavors, since there may be drift between master, what maintainers build with, and what is cached on cuda-maintainers.cachix.org. Is that correct? How many possible variations are looking at?
* Concretely which capabilities are we considering removing/adding support for? If there are capabilities that are very old, eg for hardware that is >=5 years old, then I say yeah let's totally get rid of them. 
* If cuda-maintainers.cachix.org caches packages for a capability set that differs from master, what impact will this have on UX? 

So I'm a little skeptical, but honestly this aspect of the codebase is not really my expertise so ofc open to hearing other perspectives.
