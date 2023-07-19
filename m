From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildNpmPackage fails to build pdfkit
Date: Wed, 19 Jul 2023 06:38:58 +0000
Message-ID: <244285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244285
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm trying to package https://github.com/LibreScore/dl-librescore which directly depends on https://github.com/foliojs/pdfkit.

I get the following error:
```
Error: Git dependency node_modules/pdfkit contains install scripts, but has no lockfile, which is something that will probably break. Open an issue if you can't feasibly patch this dependency out, and we'll come up with a workaround.
If you'd like to attempt to try to use this dependency anyways, set `forceGitDeps = true`.
```

If I set `forceGitDeps = true`, then I get the following error from npm:
```
npm ERR! Your cache folder contains root-owned files, due to a bug in
npm ERR! previous versions of npm which has since been addressed.
npm ERR! 
npm ERR! To permanently fix this problem, please run:
npm ERR!   sudo chown -R 1000:100 "/nix/store/qxdmy3k4s2ysgdkahi3497jab735jxz1-dl-librescore-0.34.46-npm-deps"
```

The error messages are good enough at explaining why it's a problem, but I don't know how to fix it. I'd appreciate some help!

I cannot feasibly remove the pdfkit dependency because generating PDFs is essential functionality of this package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. try to build the package `dl-librescore` from https://github.com/ners/nixpkgs/tree/dl-librescore, e.g. by issuing:
  ```console
  nix build github:ners/nixpkgs/dl-librescore#dl-librescore
  ```

### Expected behavior
The package builds.

cc @lilyinstarlight

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244285
