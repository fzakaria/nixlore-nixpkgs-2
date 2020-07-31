From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive.combined: toward less derivation references
Date: Fri, 31 Jul 2020 21:46:50 +0000
Message-ID: <94384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94384
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix path-info --store https://cache.nixos.org -rsS /nix/store/0d0p2m27smgbhcj5zsf8hx9s6lcxvxwk-texlive-combined-full-2019
```
Indicates there are about 3,700 references that have to be downloaded to realize the `texlive.combined.scheme-full` attribute. Most of these packages are pretty small, so I believe we are running into significant overhead from there being this many references.

@Infinisil suggested maybe we could incorporate `allowSubstitues = false;` to limit the number of references in the combined derivation.

cc @veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94384
