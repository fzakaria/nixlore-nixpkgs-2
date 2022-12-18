From: "meierw" <meierw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulumiPackages.pulumi-language-nodejs: 3.47.0 -> 3.49.0
Date: Sun, 18 Dec 2022 09:38:46 +0000
Message-ID: <206685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206685
X-GitHub-Login: meierw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently this PR was merged https://github.com/NixOS/nixpkgs/pull/202462
which introduced pulumiPackages.pulumi-language-nodejs at version 3.47.0.

However, because it relies on the inherited `version` from the `pulumi` package,
which is now 3.49.0, there is an issue at build time.  
The source, which is pulled based on the version, no longer matches the expected `vendorHash`, and you get the following error at build time:
```
error: hash mismatch in fixed-output derivation '/nix/store/fz8kd3dr9mg2f8f2nwq9kjvnyp1cs5c6-pulumi-language-nodejs-3.49.0-go-modules.drv':
         specified: sha256-IZIdLmNGMFjRdkLPoE9UyON3pX/GBIgz/rv108v8iLY=
            got:    sha256-gM3VpX6r/BScUyvk/XefAfbx0qYzdzSBGaWZN+89BS8=
error: 1 dependencies of derivation '/nix/store/vsadbgf0ljch4dz16q58w99z6gdvz005-pulumi-language-nodejs-3.49.0.drv' failed to build
```

Thus I fixed it, by specifying the expected hash.

Also. I changed the ordering in `pkgs/tools/admin/pulumi-packages/default.nix`, to match the alphabetical ordering which was present before the `pulumi-language-nodejs` package was introduced.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206685
base-commit: 22801996532436424d67588e0869669bb2133db3
