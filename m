From: "Jake-Gillberg" <Jake-Gillberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R package update not working
Date: Wed, 05 May 2021 14:51:56 +0000
Message-ID: <121808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121808
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to follow the [steps to update R packages](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/r.section.md). `RScript generate-r-packages.R cran > new` is failing with:

```
Error in scan(file = file, what = what, sep = sep, quote = quote, dec = dec,  :
  line 5529 did not have 7 elements
Calls: as.data.table -> read.table -> scan
Execution halted
```

**To Reproduce**
Steps to reproduce the behavior:
1. checkout NixOS/nixpkgs master
2. navigate to pkgs/development/rmodules
3. `nix-shell generate-shell.nix`
4. `Rscript generate-r-packages.R cran  > cran-packages.nix.new`

**Additional context**

I'm looking to install [RPostgres](https://github.com/r-dbi/RPostgres), released version in nixpkgs is old (1.2.1) and will not install due to bad [`configure`](https://github.com/r-dbi/RPostgres/blob/v1.2.1/configure), which is why I went down this path.

**Notify maintainers**
"@"ing some folks who modified this script:

@TikhonJelvis 
@jbedo 
@peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121808
