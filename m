From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: disable trampoline generation when installing packages
Date: Fri, 15 Jan 2021 00:17:20 +0000
Message-ID: <109370.c760559346@nixpkgs.nixlore.dev>
In-Reply-To: <109370@nixpkgs.nixlore.dev>
References: <109370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109370#issuecomment-760559346
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`package-native-compile` is a package.el option that defaults to `nil`, while `comp-enable-subr-trampolines` is a native-comp option that defaults to `t`. If you have a file containing `(advice-add 'top-level :before 'identity)`, merely loading that file anywhere will trigger a trampoline compilation in gccemacs (even in batch mode!) unless you explicitly disable it. I will probably ask the maintainer soon if `comp-enable-subr-trampolines` should default to `nil` in non-interactive mode, but I wanted to space out my emails to bug-gnu-emacs :)

To be clear, the present PR is just a workaround. Failing to compile a trampoline didn't previously result in package installation failing (as evidenced by the fact that trampolines have always failed to compile during package installation in the gccemacs Nix setup). But ~~in current gccemacs, any error during package installation (including demoted errors that wouldn't normally result in non-zero exit codes) triggers a [bug](https://debbugs.gnu.org/cgi/bugreport.cgi?bug=45854) related to autoloads in gccemacs, and this one causes another error that results in a non-zero exit code when compiling `git-commit`~~ recent changes in package.el caused such an error to interrupt package installation. I asked about the trampoline compilation behaviour.
