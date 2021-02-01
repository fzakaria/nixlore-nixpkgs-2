From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: disable trampoline generation when installing packages
Date: Mon, 01 Feb 2021 14:17:47 +0000
Message-ID: <109370.c770889931@nixpkgs.nixlore.dev>
In-Reply-To: <109370@nixpkgs.nixlore.dev>
References: <109370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109370#issuecomment-770889931
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Changes in `package.el` (https://github.com/emacs-mirror/emacs/commit/9973019764250ac1f4d77a6b426cdd9c241151c5 and https://github.com/emacs-mirror/emacs/commit/7d7bfbf0346114b116e14a4338ea235d12674f13) made it so that certain errors (related to advices and autoloads) at package install time interrupt the installation, **both in master and in feature/native-comp** (I previously thought this was `native-comp`-specific due to a mistake in bisecting the change). The `emacs-git-commit` bug only manifests in emacsGcc solely because of the trampoline compilation error is `native-comp`-specific.

The gccemacs maintainer [argues that failure to compile trampolines should be an error because it could change behaviour](https://debbugs.gnu.org/cgi/bugreport.cgi?bug=45854#55), and I think I agree. So for Nix I see two options:

- Disable trampoline compilation when installing packages, thus disabling the ability to advice some primitive functions at package install time. This is what this PR implements. This in theory could change package behaviour, but very likely won't.
- Have `EMACSNATIVELOADPATH` be set up before package installation, so compiling trampolines does not error out. This makes Nix compilation match the async compilation behaviour, but is a bit annoying because if package A adds an advice and package B requires package A, then the trampoline will (sometimes?) be compiled when installing package B. Therefore, is a package that uses advices is required by many others, we could have several copies of the compiled trampoline.
