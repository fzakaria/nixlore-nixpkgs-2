From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv unpacker unable to unpack some in-the-wild tarballs
Date: Wed, 14 Sep 2022 01:54:02 +0000
Message-ID: <191137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191137
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There are in-the-wild tarballs, especially in NPM registry, whose directory entries has `0766` permissions instead of `0755`.
GNU Tar is unable to unpack them, while some other unpackers  (WinZip, 7-Zip, ...) are

We may need to patch `gnutar` or have a fall back unpacker to handle gnutar failures.

### Steps To Reproduce
```
nix-build -E 'with import <nixpkgs> {}; fetchzip { url = "https://registry.npmjs.org/vue-grid-layout/-/vue-grid-layout-3.0.0-beta1.tgz"; }'
```
### Expected behavior
Error about sha256, but it fails earlier on unpack phase.

### Screenshots
```
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
this derivation will be built:
  /nix/store/1dh3wd59fbdvz6h0847f5gvmqvagb2p6-source.drv
building '/nix/store/1dh3wd59fbdvz6h0847f5gvmqvagb2p6-source.drv'...

trying https://registry.npmjs.org/vue-grid-layout/-/vue-grid-layout-3.0.0-beta1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  986k  100  986k    0     0  19.2M      0 --:--:-- --:--:-- --:--:-- 18.8M
unpacking source archive /build/vue-grid-layout-3.0.0-beta1.tgz
tar: package/.github/ISSUE_TEMPLATE: Cannot mkdir: Permission denied
tar: package/.github/workflows: Cannot mkdir: Permission denied
tar: package/dist/vue-grid-layout.common.js: Cannot open: Permission denied
tar: package/dist/vue-grid-layout.common.js.map: Cannot open: Permission denied
....
tar: package/website/docs/.vuepress/public/assets/img/logo-jbay.png: Cannot open: Permission denied
tar: package/website/docs/.vuepress/public/assets/img/logo.png: Cannot open: Permission denied
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /build/vue-grid-layout-3.0.0-beta1.tgz
error: builder for '/nix/store/1dh3wd59fbdvz6h0847f5gvmqvagb2p6-source.drv' failed with exit code 1;
       last 10 log lines:
       > tar: package/website/docs/.vuepress/public/examples/vue.js: Cannot open: Permission denied
       > tar: package/website/docs/.vuepress/public/examples/vue.min.js: Cannot open: Permission denied
       > tar: package/website/docs/.vuepress/theme/components/CarbonAds.vue: Cannot open: Permission denied
       > tar: package/website/docs/.vuepress/theme/components/Home.vue: Cannot open: Permission denied
       > tar: package/website/docs/.vuepress/theme/layouts/Layout.vue: Cannot open: Permission denied
       > tar: package/website/docs/.vuepress/public/assets/favicon/apple-touch-icon.png: Cannot open: Permission denied
       > tar: package/website/docs/.vuepress/public/assets/img/logo-jbay.png: Cannot open: Permission denied
       > tar: package/website/docs/.vuepress/public/assets/img/logo.png: Cannot open: Permission denied
       > tar: Exiting with failure status due to previous errors
       > do not know how to unpack source archive /build/vue-grid-layout-3.0.0-beta1.tgz
       For full logs, run 'nix log /nix/store/1dh3wd59fbdvz6h0847f5gvmqvagb2p6-source.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191137
