From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Tue, 25 Jan 2022 09:27:53 +0000
Message-ID: <156663.rc791516853@nixpkgs.nixlore.dev>
In-Reply-To: <156663.patch.65f90920df52@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev> <156663.patch.65f90920df52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#discussion_r791516853
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/patches/boehmgc-coroutine-sp-fallback.patch b/pkgs/tools/package-management/nix/patches/boehmgc-coroutine-sp-fallback.patch
> @@ -0,0 +1,42 @@
> [...]
> ++        } else {
> ++          if (pthread_getattr_np(p->id, &pattr)) {
> ++            ABORT("GC_push_all_stacks: pthread_getattr_np failed!");
> ++          }
> ++          if (pthread_attr_getstacksize(&pattr, &stack_limit)) {
> ++            ABORT("GC_push_all_stacks: pthread_attr_getstacksize failed!");
> ++          }
> ++          // When a thread goes into a coroutine, we lose its original sp until

This patch is not up-to-date with https://github.com/NixOS/nix/blob/master/boehmgc-coroutine-sp-fallback.diff

Don't know if we should include that memory leak fix.
