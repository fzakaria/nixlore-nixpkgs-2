From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Explicitly given `PKG_CONFIG_PATH` is overridden in `nix-shell -p pkg-config`
Date: Thu, 04 Nov 2021 22:16:49 +0000
Message-ID: <144657.c961475030@nixpkgs.nixlore.dev>
In-Reply-To: <144657@nixpkgs.nixlore.dev>
References: <144657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144657#issuecomment-961475030
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the `execve()` syscall generated, as shown by `strace`:

```
execve(
  "/nix/store/4i8gjibx3ni6p6bhv9yk5x6pbz0gqbdj-pkg-config-0.29.2/bin/pkg-config",
  ["/nix/store/4i8gjibx3ni6p6bhv9yk5x6pbz0gqbdj-pkg-config-0.29.2/bin/pkg-config", "--debug", "--validate", "libpng"],
  # env vars
  [
    "PKG_CONFIG_PATH=", ...,
    "NIX_PKG_CONFIG_WRAPPER_TARGET_TARGET_x86_64_unknown_linux_gnu=1",
    "IN_NIX_SHELL=impure", ...,
    "NIX_PKG_CONFIG_WRAPPER_FLAGS_SET_x86_64_unknown_linux_gnu=1", ...
  ]) = 0
```

`PKG_CONFIG_PATH=` is the culprit, it sets the variable to be empty empty.
