From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 14 Sep 2023 10:01:37 +0000
Message-ID: <255086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Lists are pretty bad for overriding, this PR proposes to use an attribute set for `environment.systemPackages` so that we can more easily disable packages or override the derivation for a package.

In order not to break the current API, we use the `coercedTo` type so that we can still accept a list of derivations and we convert this list into an attribute set. This should therefore be a non-breaking change.

We also allow for a shorthand syntax:
```nix
environment.systemPackages = {
  inherit (pkgs) acl;
};
```
Which gets coerced into
```nix
environment.systemPackages = {
  acl = {
    enable = true;
    package = pkgs.acl;
    outputs = {
      bin = true;
      man = true;
    };
  };
};
```
where the outputs were taken from `meta.outputsToInstall` and can be individually disabled (hence the attrset that maps every output to a boolean).

The nixos test gives a good overview of what the syntax would look like.

@roberth @infinisil @nikstur : I'd love to get your thoughts on this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/255086
base-commit: 6d11e88fed7c5c1e375f2293f3e842ff895d9ffd
