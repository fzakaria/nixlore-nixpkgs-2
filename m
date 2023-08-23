From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Improve section on how to use Quicklisp/ASDF/other library manager for `lisp-modules`
Date: Wed, 23 Aug 2023 18:53:27 +0000
Message-ID: <248132.c1690476778@nixpkgs.nixlore.dev>
In-Reply-To: <248132@nixpkgs.nixlore.dev>
References: <248132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248132#issuecomment-1690476778
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for catching that, I fixed those issues in commit https://github.com/NixOS/nixpkgs/pull/251006/commits/952781729fbc137349a043daf2aaa2aa0e2e023c

regarding [Importing packages from Quicklisp](https://nixos.org/manual/nixpkgs/stable/#lisp-importing-packages-from-quicklisp), I can see some further issues with it:

- It says that packages are 'imported', but doesn't say to where - perhaps we should say up front that the result of the import process is the file `imported.nix` (this is mentioned further down, but maybe should be said earlier). Maybe also say that the goal of the import process is to save people some work of writing Nix expressions by auto generating those expressions and hoping they just work - I don't remember the numbers now, but a majority of them do work.
- It mentions the untracked "packages.sqlite" file, but doesn't say that the file can be deleted at will
- It says that the maintainer should "re-run" the `ql-import.lisp` script, but doesn't explicitly say when - it's mentioned that the script pulls the latest data from Quicklisp, but maybe we should explicitly say that the script should run when there is a new Quicklisp release.

> I'm still not able to grasp why we're creating extensions and adding them in packages.nix

This seems to be an issue with the [Defining packages manually inside Nixpkgs](https://nixos.org/manual/nixpkgs/stable/#lisp-defining-packages-inside) section. In an ideal world, we just import the Quicklisp data, add native dependencies and everything works, but some packages decide to do weird stuff like creating files other than FASL during compilation. Other packages simply don't exist in Quicklisp. For these packages, we override them in `packages.nix`

> lem-ncurses and lem-sdl should only be exposed to the lem package, right?

Wchichever you prefer - though the convention so far has been to package things as one ASDF system per expression in `packages.nix`. Then apps such as StumpWM or Nyxt (or Lem) can use things from `sbcl.pkgs` as inputs. The advantage of having it in `packages.nix` is that it will appear in all supported CL implementations: `sbcl.pkgs.lem`, `ccl.pkgs.lem`, `ecl.pkgs.lem` etc. If you place it somewhere else, you don't have access to `build-asdf-system`, only to `<lisp>.buildASDFSystem`, which is specific to one CL.
