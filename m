From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: copy/move LaTeXML outside of perl-packages
Date: Sat, 27 Mar 2021 00:24:39 +0000
Message-ID: <117740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117740
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
LaTeXML (LaTeX to XML converter written in perl) currently sits inside perl-packages, but it may be better placed outside. The idea came up in a PR https://github.com/NixOS/nixpkgs/pull/117161#discussion_r599094300, for different reasons:
 - the default installation could benefit from overriding `imagemagick` with `imagemagickBig`
 - upgrade/installation/removal is different from an application
 - users are probably more interested in the `latexml*` executable rather than the modules anyway

**To Reproduce**
For installation/upgrade/removal, one needs to install `nix-env -i perl5.32.0-LaTeXML` (or `nix-env -iA nixpkgs.perlPackages.LaTeXML`). As far as I can tell, it will stop getting updates when perl5.32 gets out of nixpkgs.

**Expected behavior**
I think `nix-env -i/-u/-e latexml` would be more inline with user expectations, or at least mine. Ideally, `latexml` should install only binaries and manpages; for the perl modules one should still use `perlPackages.LaTeXML`.

**Notify maintainers**

@veprbl @stigtsp @matthuszagh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117740
