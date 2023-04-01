From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Sat, 01 Apr 2023 14:42:50 +0000
Message-ID: <217243.rc1155120054@nixpkgs.nixlore.dev>
In-Reply-To: <217243.rc1155024652@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.rc1155024652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1155120054
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/salve-mundi.nix b/pkgs/applications/misc/hello/salve-mundi.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +
> +  /* Tidy up the package attributes and make them useful */
> +
> +  __cleanAttrs = true;
> +  passthru.exe = lib.getExe finalAttrs.finalPackage;
> +  # We allow `hello.src` to be used in tests and examples, despite __cleanAttrs
> +  passthru.src = finalAttrs.src;

`src` -> `internals.src` should be fine for individual "override" packages you write.

There is no general way to get all sources in using just the expression language, so we don't lose the capability to generically retrieve all sources, because we never had that in the language. Simply put, not all packages have a `src`, and not all sources appear in `src`, and you can hide "anything" in a dependency of a derivation a string context.
This task is better achieved by analyzing the `.drv` graph, you can find _all_ the derivation input sources (file references and builtin fetcher results) and fixed output derivations. You may even do this from within a derivation.
