From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Sat, 24 Apr 2021 00:44:11 +0000
Message-ID: <120141.c826006566@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-826006566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On old versions of ``nix search`` you can run the following:

```ShellSession
$ command nix search hello
warning: using cached results; pass '-u' to update the cache
* nixpkgs.gnome3.iagno (iagno-3.38.1)
  Computer version of the game Reversi, more popularly called Othello

* nixpkgs.hello (hello)
  A program that produces a familiar, friendly greeting

* nixpkgs.hello-unfree (example-unfree-package-1.0)
  An example package with unfree license (for testing)

* nixpkgs.hello-wayland (hello-wayland-unstable)
  Hello world Wayland client

* nixpkgs.javaPackages.mavenHello_1_0 (maven-hello)
  Maven Hello World

* nixpkgs.javaPackages.mavenHello_1_1 (maven-hello)
  Maven Hello World
```

When you do the same with newer versions you get one of these errors:

```ShellSession
$ NIX_CONFIG="experimental-features =" command nix search hello
error: experimental Nix feature 'nix-command' is disabled; use '--experimental-features nix-command' to override
```

```ShellSession
$ NIX_CONFIG="experimental-features = nix-command" command nix search hello
error: experimental Nix feature 'flakes' is disabled; use '--experimental-features flakes' to override
```

```ShellSession
$ NIX_CONFIG="experimental-features = nix-command flakes" command nix search hello
error: cannot find flake 'flake:hello' in the flake registries
```

```ShellSession
$ NIX_CONFIG="experimental-features = nix-command flakes" command nix search #hello
...
all packages that are searchable
...
```

```ShellSession
$ NIX_CONFIG="experimental-features = nix-command flakes" command nix search nixpkgs#hello
* legacyPackages.x86_64-linux.hello (2.10)
  A program that produces a familiar, friendly greeting
```

Only way I found to get the old behavior back is ``nix-shell -p nix --run "nix search hello"``

So I think that enabling experimental-features for nixUnstable by default is not really an option.
