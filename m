From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hash utilities like md5sum only available in busybox
Date: Fri, 11 Feb 2022 12:49:32 +0000
Message-ID: <159233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159233
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Currently, to get utils like `md5sum`, `sha256sum`, one installs the `busybox` package. However, it shadows other programs, e.g. `less`.

(I hope the claim above is true. I searched `bin/md5sum` with `nix-locate`, and there's only a handful of matches.)

### Steps To Reproduce
Steps to reproduce the behavior:
1. In an overlay, define `busybox = prev.lowPrio busybox`
2. List `busybox` in either `environment.packages` or `home.packages`
3. Run `less`. Now it becomes colorless. Note that I don't list `less` explicitly

### Expected behavior
I just want the hash utilities part of the busybox. Can we have a dedicated package for that, something named like `hashutils`?

### Additional context
For now I just define my own `hashutils` in an overlay:

```nix
final: prev: {
  hashutils = prev.symlinkJoin {
    name = "hashutils";
    paths = map (prog: prev.writeScriptBin prog "${prev.busybox}/bin/${prog} $@") [
      "md5sum"
      "sha256sum"
      "sha512sum"
    ];
  };
}
```

But I imagine these hash utils are used frequently, and I feel install `busybox` whole sale can be a bad idea, because it shadows some other tools and users may be surprised.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159233
