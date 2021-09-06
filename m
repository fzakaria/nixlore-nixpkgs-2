From: "fxkrait" <fxkrait@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeciv: do not enable gtkClient always on linux
Date: Mon, 06 Sep 2021 19:36:13 +0000
Message-ID: <136905.c913825620@nixpkgs.nixlore.dev>
In-Reply-To: <136905@nixpkgs.nixlore.dev>
References: <136905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136905#issuecomment-913825620
X-GitHub-Login: fxkrait
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
greghab@nixGreg:~/dev/nixpkgs/ > freeciv-qt
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

zsh: IOT instruction (core dumped)  freeciv-qt
```

- I believe it's related to the note at the bottom of https://nixos.wiki/wiki/Qt, and it needs the `wrapQtAppsHook` treatment.
  - (Assuming my testing procedure is correct and it's not user error: I applied the changes to a branch in my local nixpkgs, and installed it with running `nix-env -f . -iA freeciv_qt` at the root directory, on nixos-unstable).
