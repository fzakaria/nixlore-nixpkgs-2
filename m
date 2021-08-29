From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] New hook: sphinxHook to build documentation into different formats/outputs
Date: Sun, 29 Aug 2021 14:36:14 +0000
Message-ID: <136100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136100
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- New hook: sphinxHook
- python3.pkgs.dropbox: use git source, not pypi tarball
- python3.pkgs.dropbox: build sphinx documentation

###### Motivation for this change

Personally, I have big overlay with offline documentation built separately,
since nixpkgs does not provide it for many packages. With this patch, we can
get proper offline upstream with little work on the side of individual
derivation author.

Price is build time, especially of pdf, and, to lesser extend, size of
build closure (texlive is quite big).

Alternative approach is to build separate
derivations with documentations. As pointed in
https://github.com/NixOS/nixpkgs/pull/136042, this has discoverity
issues, which can be solved with faking outputs in following way:

````
let
  withSphinx = opts: drv:
    let html = builtHtml (opts.sphinxRoot ? "doc/source") drv.src;
        text = builtText (opts.sphinxRoot ? "doc/source") drv.src;
        singlehtml = builtSingleHtml (opts.sphinxRoot ? "doc/source") drv.src;
    in drv // { Documentation = { inherit html text singlehtml;}; };
in
  withSphinx python3.pkgs.dropbox;
```

Extra thoughts on these approaches? Other ideas how to build offline
documentation?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136100
base-commit: 70815fd69132a547631bb651d485f20ee04e222d
