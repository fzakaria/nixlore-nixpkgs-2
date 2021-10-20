From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Wed, 20 Oct 2021 20:10:47 +0000
Message-ID: <126990.c947999710@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#issuecomment-947999710
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Simply applying the patch doesn't work as custom SGX headers are needed that are introduced with the patch.
> 
> If the headers come with the patch I don't understand the problem. Applying the patch to nixpkgs openmp would be the best solution to collect potential other patches.

I did a poor job at explaining that. The dependency on headers (`#include ...`) is introduced with the patch, not the headers themselves. The patch relies on SGX buildenv which does a lot of things and openmp is built with a custom Makefile because of that. 

If this is non-negotiable I can look how to hack the build on top of the current package but it will be non-trivial. It's also worth mentioning that we don't do any worse than the Intel build since openmp builds to a static lib and is shipped with the SDK.
