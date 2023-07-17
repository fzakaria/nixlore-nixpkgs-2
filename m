From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw-wayland-minecraft: init at unstable-2023-06-01
Date: Mon, 17 Jul 2023 16:21:21 +0000
Message-ID: <243950.c1638465471@nixpkgs.nixlore.dev>
In-Reply-To: <243950@nixpkgs.nixlore.dev>
References: <243950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243950#issuecomment-1638465471
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you provide a nix expression that I can use to test this with prismlauncher?

```shell
$ nix build --impure --expr 'with import (builtins.getFlake "github:NixOS/nixpkgs/c59dad9a74e37d27be4b028e3ef008be5b5a8ca1") {}; pkgs.prismlauncher.override {glfw = pkgs.glfw-wayland-minecraft;}'
```

In Prism Launcher, you need to add a JVM arg if you want to test newer versions (the checkbox for overriding GLFW doesn't work for LWJGL 3.3.1 or newer)

Add a JVM arg like this:
```
-Dorg.lwjgl.glfw.libname=/nix/store/4ccccfy2dqzjs6wfnyhi8yy4p050aq0c-glfw-wayland-minecraft-unstable-2023-06-01/lib/libglfw.so.3.4
```

---

But as Prism doesn't do anything with glfw in its `LD_LIBRARY_PATH` anyway, you can also use your existing Prism Launcher install and add the JVM arg above after builing this package

```shell
$ nix build github:NixOS/nixpkgs/c59dad9a74e37d27be4b028e3ef008be5b5a8ca1#glfw-wayland-minecraft
```
