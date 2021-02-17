From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package antora-xref-validator
Date: Wed, 17 Feb 2021 10:47:05 +0000
Message-ID: <113392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113392
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

antora-xref-validator is a "backend" for the Antora documentation site generator that performs crosslink validation.

Without the xref validator in your workflow it's too easy to create broken internal links.

I've tried to package it by adding it to `node-packages.json` as

```
, { "@antora/xref-validator": "git+https://gitlab.com/antora/xref-validator#v1.0.0-alpha.13" }
```

However, this didn't work because of optional dependencies that seem to be required at runtime.

I've [asked](https://gitlab.com/antora/xref-validator/-/issues/10) why. Depending on the answer, we might continue the `node2nix` approach.

**yarn2nix?**

Meanwhile, for my own use case I'm now using `yarn2nix-moretea`. See https://github.com/hercules-ci/docs.hercules-ci.com/tree/master/antora It seems to work well.

Perhaps this approach could be used in Nixpkgs too. It'd simplify the hand-written portion of the antora package.

**Metadata**

* homepage URL: https://gitlab.com/antora/xref-validator
* source URL: https://gitlab.com/antora/xref-validator
* license: MPLv2
* platforms: all

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113392
