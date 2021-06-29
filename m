From: "greedy" <greedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: move libxml2 to propagatedBuildInputs
Date: Tue, 29 Jun 2021 13:13:15 +0000
Message-ID: <128586.c870588070@nixpkgs.nixlore.dev>
In-Reply-To: <128586@nixpkgs.nixlore.dev>
References: <128586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128586#issuecomment-870588070
X-GitHub-Login: greedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I wake up this morning I find myself wondering whether this is the right way to handle this situation. On the one hand, the existing inclusion of zlib and ncurses (unless this is just to provide the terminfo files) seems like a precedent for this approach. On the other hand, these are not runtime dependencies in the sense that they need to be propagated inputs to run the LLVM tools; for this, the reference in the shared library is enough. They also do not need to be propagated to dependents that link LLVM dynamically.

Here are possible strategies I can see:

* Do not include these libraries in propagatedBuildInputs. Dependents that link statically need to include them directly in their buildInputs. This could be smoothed by adding a staticLinkDependencies passthru in the llvm package so dependents can easily pick up the right set of extra build inputs.
* Put the static libraries in a different output and include the libraries in the propagated-build-inputs for that output only. However, I'm unaware of any mkDerivation attributes to support per-output propagated build inputs.
* Patch llvm-config to include the appropriate `-L` options for linking these libraries in the `--link-static --system-libs` output.
* Don't build static libraries in the regular llvm package and have a separate derivation that only provides the static libraries and header files. This package would include ncurses, libxml2, etc. as propagatadBuidInputs but the regular one would not.

Thoughts?
