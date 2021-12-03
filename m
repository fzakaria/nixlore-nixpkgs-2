From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Fri, 03 Dec 2021 10:47:59 +0000
Message-ID: <144253.c985416954@nixpkgs.nixlore.dev>
In-Reply-To: <144253@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#issuecomment-985416954
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can give it a try with MKL, but my suspicion is that this will not solve all the problems. It fails also on aarch64 (which we could deactivate?), where MKL  does not work. I think the problem is somewhere else: `pyscf-2.0.1` builds just fine on my internal Hydras on x86_64-linux with AMD Epyc as well as on Intel Xeon with the Openblas default. 
Looking at logs of the build failures, it looks more like resource limit of Hydra's builders (it complains about too many open files).
