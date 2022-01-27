From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: recommended-proxy-headers.conf is included both globally and when using proxy_pass
Date: Thu, 27 Jan 2022 07:12:16 +0000
Message-ID: <156956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156956
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using `recommendedProxySettings`, `recommended-proxy-headers.conf` in included in the "global" http block and in every location if `proxy_pass` is used.

Isn't the location `include` redundant?

Also, since it's included in the `http` I cannot figure out how to override one header. I want to override `X-Forwarded-Proto`. I should be able to add a "manual" location using `extraConfig` but since the same header is set in the `http` block, it's only appended and causing problems. I would have to disable `recommendedProxySettings`, which I don't want to do.

### Steps To Reproduce

### Expected behavior

### Screenshots

### Additional context

### Notify maintainers

@fpletz

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.83, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre346004.5aaed40d22f, nixos-unstable-22.05pre346004.5aaed40d22f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156956
