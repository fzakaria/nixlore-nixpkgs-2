From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFlagsArray concatenated into single string for buildGoModule
Date: Wed, 30 Sep 2020 21:25:24 +0000
Message-ID: <99200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99200
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `buildFlagsArray` is always provided to `go build` as a single string, not an array, and therefore treated as a single argument.

**To Reproduce**

Build this package:

```
    krew = { stdenv, buildGoModule, fetchFromGitHub, lib }:
    buildGoModule rec {
      pname = "krew";
      version = "v0.4.0";

      src = fetchFromGitHub {
        owner  = "kubernetes-sigs";
        repo   = "krew";
        rev    = version;
        sha256 = "1fcbpipnbms096c36b2z06ysfwyjj22lm1zd1r5xlv5gp24qimlv";
      };

      vendorSha256 = "1bmsjv5snrabd9h9szkpcl15rwxm54jgm361ghhy234d2s45c3gn";

      doCheck = false;

      CGO_ENABLED=0;
      version_pkg="sigs.k8s.io/krew/internal/version";
      buildFlagsArray = [ "-tags" "netgo" "-ldflags='-w -X ${version_pkg}.gitTag=${version}'" ];
      subPackages = [ "cmd/krew/..." ];
    };
```

**Expected behavior**

`krew` available in the result.

**Observed behavior**

```
Building subPackage ./cmd/krew/...
flag provided but not defined: -tags netgo -ldflags
usage: go install [-i] [build flags] [packages]
Run 'go help install' for details.
builder for '/nix/store/3rapy270vznjga4941smqvy6swsx9792-krew-v0.4.0.drv' failed with exit code 1
```

It took me a while to realize "flag provided but not defined" referred to the whole line - `go build` interpretes its input as 
`-tags netgo -ldflags` = `'-w -X ${version_pkg}.gitTag=0.4.0'`

**Notify maintainers**
@kalbasit @zowoq @Mic92

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.61, NixOS, 20.03.2873.10aede9bcfe (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.2873.10aede9bcfe, nixpkgs-20.03.2873.10aede9bcfe"`
 - channels(judson): `"home-manager-20.03, nixpkgs-20.03.2873.10aede9bcfe"`
 - nixpkgs: `/home/judson/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99200
