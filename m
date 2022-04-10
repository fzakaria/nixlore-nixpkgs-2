From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: 27.2 -> 28.1
Date: Sun, 10 Apr 2022 00:28:11 +0000
Message-ID: <168076.c1094148129@nixpkgs.nixlore.dev>
In-Reply-To: <168076@nixpkgs.nixlore.dev>
References: <168076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168076#issuecomment-1094148129
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a liberty enabling nativecomp by default and deleting (possibly) an unused patch file. 

I did not build and test all of the 44 packages that depend on the `emacs` package. I also didn't manage to make `emacs-daemon` test to succeed: it errors out with something like this
```
vm-test-run-emacs-daemon> (finished: waiting for success: systemctl --user status emacs.service | grep 'Active: active', in 3.30 seconds)
vm-test-run-emacs-daemon> machine: must succeed: emacsclient --create-frame $EDITOR >&2 &
vm-test-run-emacs-daemon> (finished: must succeed: emacsclient --create-frame $EDITOR >&2 &, in 0.02 seconds)
vm-test-run-emacs-daemon> machine: waiting for emacseditor to appear on screen
vm-test-run-emacs-daemon> machine: sending monitor command: screendump /build/tmp9p0v4guu/ppm
vm-test-run-emacs-daemon> machine: waiting for monitor prompt
vm-test-run-emacs-daemon> (finished: waiting for monitor prompt, in 0.00 seconds)
vm-test-run-emacs-daemon> (finished: sending monitor command: screendump /build/tmp9p0v4guu/ppm, in 0.00 seconds)
vm-test-run-emacs-daemon> machine # Waiting for Emacs...
vm-test-run-emacs-daemon> machine # *ERROR*: Unknown terminal type
```
and then just cycles infinitely. Executing the binary and doing some trivial tasks works just fine.

Any help would be appreciated.
