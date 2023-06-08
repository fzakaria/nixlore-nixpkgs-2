From: "Calvin-L" <Calvin-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cairo (dead link to CVE-2020-35492.patch)
Date: Thu, 08 Jun 2023 21:32:38 +0000
Message-ID: <236742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236742
X-GitHub-Login: Calvin-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-env -i cairo`

(My `nix` is rooted at `/opt/nix` so it cannot use prebuilt binaries.)

### Build log

Relevant excerpt:

```
building '/opt/nix/store/gb8r2pfzzyczc9im4qaxv91lnfdahj9n-CVE-2020-35492.patch.drv'...

trying https://github.com/freedesktop/cairo/commit/78266cc8c0f7a595cfe8f3b694bfb9bcc3700b38.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     9    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download CVE-2020-35492.patch from any mirror
error: builder for '/opt/nix/store/gb8r2pfzzyczc9im4qaxv91lnfdahj9n-CVE-2020-35492.patch.drv' failed with exit code 1
```

### Additional context

The URL of CVE-2020-35492.patch is now dead. See
https://github.com/NixOS/nixpkgs/blob/8a7d5c039cacc83bd1926aaabc04d541e04a1460/pkgs/development/libraries/cairo/default.nix#L52

```
$ curl -Lf 'https://github.com/freedesktop/cairo/commit/78266cc8c0f7a595cfe8f3b694bfb9bcc3700b38.patch'
curl: (22) The requested URL returned error: 404
```

### Notify maintainers

Added by @EggBaconAndSpam in #131949

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
find: ‘/nix/var/nix/profiles/per-user’: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236742
