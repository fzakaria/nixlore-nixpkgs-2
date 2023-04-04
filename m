From: "leonklingele" <leonklingele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule: binaries return an empty string for `runtime.GOROOT()`
Date: Tue, 04 Apr 2023 20:29:51 +0000
Message-ID: <224701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224701
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Binaries built using `buildGoModule` return an empty string for `runtime.GOROOT()`. This will change behavior and most likely break all apps relying on `GOROOT`.

I noticed that `swag init` (see [`go-swag`](https://github.com/NixOS/nixpkgs/blob/fb3a9cec932aa6fe44119f944389c7c5a1b02070/pkgs/development/tools/go-swag/default.nix)) was producing inconsistent results based on whether it was installed through `nix-shell --pure -p go-swag`, installed using `go install github.com/swaggo/swag/cmd/swag@latest` or build manually from the GitHub repo.

`go-swag` relies on `runtime.GOROOT()` to ignore files from the Go stdlib: https://github.com/swaggo/swag/blob/e67c96576bc94cbb0acc8026885ed53e0b08ad04/packages.go#L96

This prefix-check always returns true due to `runtime.GOROOT() == ""`, effectively ignoring _all_ files.

As it is unknown if this breaks other apps (due to them depending directly on `GOROOT`, or one of their dependencies), this should be fixed in `buildGoModule` and not only for the `go-swag` nixpkg.

### Steps To Reproduce

Minimal reproducible here: https://git.helsinki.tools/leon.klingele/nix-buildgomodule-bug
Build it using `buildGoModule`. Running it will output something similar to

```sh
[..]
runtime.GOROOT() == "" true
```

### Expected behavior

I don't have a nix system at hand so I can't tell the exact output. But that one line which says `true` in the output above should say `false` instead.

### Notify maintainers

Sorry for the spam. I'm going to mentioning all users who have contributed to the Go compiler package this year.

@dotlambda @zowoq @Stunkymonkey @zhaofengli @trofi @yu-re-ka

### Metadata

s.a., will update tomorrow if required.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224701
