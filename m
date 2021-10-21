From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lispPackages CI?
Date: Thu, 21 Oct 2021 10:27:30 +0000
Message-ID: <142457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142457
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we have a well-defined Continuous Integration setup for the Lisp libraries (`lispPackages`) in nixpkgs? If so then how might that work? Or do we already have one?

I ask for a couple of reasons:

- I've been contributing updates to the Lisp package collection lately and I'm only testing them on Linux-SBCL-x86. I'm wondering if there is an easy way to detect further effects after merge e.g. breakages/unbreakages with other platforms and compilers.
- The peculiar way that nixpkgs builds Lisp libraries seems to be effective for uncovering bugs in upstream projects. If we can easily browse a matrix of project-compiler-platform build failures this could be a valuable source of bug reports for those projects.

Maybe a Hydra jobset that builds `map lispPackagesFor [ sbcl ccl abcl clisp gcl ecl ]` on multiple platforms would fit the bill? (Or maybe that's not how things are done these days?)

cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142457
