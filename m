From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `samba` cross-compilation fails
Date: Fri, 11 Nov 2022 15:20:19 +0000
Message-ID: <200638.c1311814418@nixpkgs.nixlore.dev>
In-Reply-To: <200638@nixpkgs.nixlore.dev>
References: <200638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200638#issuecomment-1311814418
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a bisect, one for `armv7l-hf-multiplatform` and again for `aarch64-multiplatform`. And I rechecked some things manually, because the result makes no sense! Both bisects came up with f7df1e77d56ab4bc51ceca396545d00e81bedc48 as the first bad commit. But I think this is a red herring, because [it's `git` that fails to build](https://gist.github.com/Majiir/1249e2f3b91fb33472fdefb5aec630ae), not `samba`. I will see if I can isolate the confounding failures.
