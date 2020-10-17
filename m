From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Sat, 17 Oct 2020 07:54:23 +0000
Message-ID: <100660.rc506860329@nixpkgs.nixlore.dev>
In-Reply-To: <100660@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506860329
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,298 @@
> [...]
> +
> +## Double Invocation
> +
> +> ⚠️ This pattern is the simplest but may cause unnecessary rebuilds due to the output hash changing.
> +
> +The double invocation is a _simple_ way to get around the problem that _nix-build_ may be sandboxed and have no Internet connectivity.
> +
> +It relies on the fact that Nix allows network access for **Fixed Output Derivations**.

This sounds a bit hacky but it's not the actual hacky part, the way I see it. I'd phrase it as

```suggestion
It treats the entire Maven repository as a single source to be downloaded, relying on Maven's dependency resolution to satisfy the output hash. This is similar to fetchers like `fetchgit`, except it has to run a Maven build to determine what to download.
```
