From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NGINX packages internal overrides are impossible
Date: Fri, 18 Nov 2022 23:02:15 +0000
Message-ID: <201820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201820
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

NGINX derivations cannot be internally overriden, due to a double `callPackage` pattern (one in `all-packages.nix` and one in `nginx/$variant.nix`).

See: https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/http/nginx/quic.nix#L6

Therefore, it is impossible to override `configureFlags` for example.

A suggestion in Matrix Nixpkgs dev channel was to replace the second `callPackage` (the one linked above) by:

```
nginx.overrideAttrs (...)
```

Which can be chained (and merged) without any issue.

If people are fine with this PR, I can submit it.

### Steps To Reproduce

`pkgs.nginxQuic.override { configureFlags = [ ... ]; }` won't work.

### Expected behavior

It should be possible to override the inner signature of the `generic.nix` NGINX builder.

### Additional context

I tried to do a workaround for #201789 through a lot of override magic and figured out it was nearly impossible without inlining existing code.

### Notify maintainers

@thoughtpolice @fpletz @globin @ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201820
