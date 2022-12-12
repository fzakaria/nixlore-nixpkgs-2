From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 20:12:36 +0000
Message-ID: <205190.rc1046345246@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1044310682@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1044310682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046345246
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +
> +This document documents why the `lib.path` library is designed the way it is.
> +
> +The purpose of this library is to process paths. It does not read files from the filesystem.
> +It exists to support the native Nix path value type with extra functionality.
> +
> +Since the path value type implicitly imports paths from the "eval-time system" into the store,
> +this library explicitly doesn't support build-time or run-time paths, including paths to derivations.

Yes that's the implicit behavior I'm referring to. By build-time and run-time paths I mean paths that are accessed only at build-/run-time, such as `${pkgs.hello}/bin/hello` (could be at build-time or run-time, but not eval-time) or `/var/lib/someService` (could be at run-time, but not build- or eval-time).

I think it's important to mention this, but I'll rewrite this a bit: https://github.com/NixOS/nixpkgs/pull/205190/commits/a5689973b9080ac5a1717464e40e5ed57f615120#diff-ab1a63468e8f21054c7a832ed1b8e63c39970d3d17c0127b8cf57e88c148f8daL11-R14
