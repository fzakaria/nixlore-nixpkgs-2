From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proposing another implementation of lisp-modules
Date: Thu, 20 Jan 2022 11:07:24 +0000
Message-ID: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

I made a small [nix library](https://github.com/uthar/nix-cl) (`nix-cl`), for working with ASDF and Quicklisp, which has been working great for me recently. The code is still a mess but I want to show it to you and see if it sparks interest. 

Basically I think it could replace the current `lisp-modules` and provide a number of benefits.

If you'd like to test it out you should use `direnv` or source `.envrc` to get the examples working. (Have to set NIX_PATH). 
(Also worth noting, I think that `nixpkgs` doesn't provide Clasp but it worked with my own version.)

I had these problems with `lisp-modules` - please correct me if I'm wrong here:

- Had to read the source to find how to run a lisp wrapper (`common-lisp.sh`) - no documentation
- It leaks FASL's into `$HOME` #142604
- Hard to work with Quicklisp (have to build everything ahead of time, which is slow): #150941
- CFFI doesn't work on ABCL (the one library that I know of which requires a `.jar` in the `CLASSPATH`)
- Can't have multiple lisps in one `nix-shell` because a lisp-with-packages is achieved by putting the libraries themselves in `buildInputs` and running the generic `common-lisp.sh`
- Doesn't support ASDF systems where `.asd` is **not** in the root directory (e.g. [jzon](https://github.com/Zulu-Inuoe/jzon))

Which are improved in `nix-cl`:
- Has some documentation on how to run a `${lisp}WithPackages`
- `CL_SOURCE_REGISTRY`, `ASDF_OUTPUT_TRANSLATIONS` are set in a granular way, per package
- It  generates nix expressions for **everything** in quicklisp, which works well because of Nix's laziness. One can then just pick what they want from that.
- Can declare Java libraries for ABCL
- `abclWithPackages`/`cclWithPackages`/`eclWithPackages`/`sbclWithPackages` etc. makes it possible to have multiple lisps in one `nix-shell`
- Works for `asd`'s not in root by using "//" suffix to CL_SOURCE_REGISTRY (cool feature of ASDF - [manual](https://asdf.common-lisp.dev/asdf/Shell_002dfriendly-syntax-for-configuration.html#Shell_002dfriendly-syntax-for-configuration))
- Easy to package things not in quicklisp. Minimal package is `pname`,`version`,`src`.

There are issues with it still where I haven't had the need to fix them:
- CLASSPATH handling assumes `/share/java/*.jar` (from `fetchMavenArtifact`)
- Haven't handled the case where the manually defined packages could use the quicklisp-imported ones as dependencies (worked around by just copying the code to manual packages)
- Java jars are included unnecessarily in non-java lisp wrappers
- Weird prefix for libs beginning with a number (e.g. `_3d-vectors`)

@7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155851
