From: "axelf4" <axelf4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: 27.2 -> 28.1
Date: Wed, 13 Apr 2022 13:56:38 +0000
Message-ID: <168076.c1098083299@nixpkgs.nixlore.dev>
In-Reply-To: <168076@nixpkgs.nixlore.dev>
References: <168076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168076#issuecomment-1098083299
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also didn't manage to make `emacs-daemon` test to succeed: it errors out with something like this
> 
> ```
> [...]
> vm-test-run-emacs-daemon> machine # Waiting for Emacs...
> vm-test-run-emacs-daemon> machine # *ERROR*: Unknown terminal type
> ```
> 
> and then just cycles infinitely.

I took a look at this, and from [what I gather](https://unix.stackexchange.com/a/119891/296839) explicitly setting the `display` frame parameter makes `make-frame` not try to make sense of the `dumb` TTY type when no GUI frames exist yet. That is, this patch makes the test succeed:

```diff
diff --git a/nixos/tests/emacs-daemon.nix b/nixos/tests/emacs-daemon.nix
index d53031a67f6..310e93e19b0 100644
--- a/nixos/tests/emacs-daemon.nix
+++ b/nixos/tests/emacs-daemon.nix
@@ -33,7 +33,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
       )
 
       # connects to the daemon
-      machine.succeed("emacsclient --create-frame $EDITOR >&2 &")
+      machine.succeed("emacsclient --no-wait --frame-parameters='((display . \"'\"$DISPLAY\"'\"))' --create-frame $EDITOR >&2")
 
       # checks that Emacs shows the edited filename
       machine.wait_for_text("emacseditor")
```

I have to say, I do not fully understand what actually caused the test to start failing, but it is safe to say that it is an upstream issue based on the workaround.
