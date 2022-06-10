From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchzip: force UTF-8 compatible locale to unpack non-ASCII symbols
Date: Fri, 10 Jun 2022 20:55:02 +0000
Message-ID: <176253.c1152731757@nixpkgs.nixlore.dev>
In-Reply-To: <176253@nixpkgs.nixlore.dev>
References: <176253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176253#issuecomment-1152731757
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before merging it Sandro also suggested finding up existing problematic tarballs. We can recalculate their hashes as part of this PR. I'll try to extract at least some of problematic ones.

Very crude way to find `.zip` sources and test to fetch them:

```
# extract:
$ nix-env -qaP -I nixpkgs=. | awk '{print $1}' | while read p; do a=${p#nixos.}; nix-instantiate --eval --expr "with import ./. {}; \"$a.src: \${lib.concatStringsSep \" \" ($a.src.urls or [])}\""; done |& fgrep .zip > all-zips

# test:
$ cat all-zips | tr '":' '  ' | awk '{print $1}' | while read a; do echo $a; nix build -f. $a; nix build -f. $a --rebuild; done
```

List of suspects that started failing:
- [x] coq_8_13.src:
- [x] coq_8_14.src:
- [x] coq_8_15.src:
- [x] coq_8_16.src:
- [x] eduli.src:

List of already failing builds (fetch fails upstream URL):
- asciidoctorj.src:
- coqPackages.zorns-lemma.src:
- enblend-enfuse.src:
- gtdialog.src:
- ifm.src:
- irpf.src:
- jbake.src:
- kwm.src:
- xmlbeans.src:

List of already failing builds (hash mismatch, changed tarball?):
- coqPackages.corn.src:
- imagej.src:
- ipmicfg.src:
- libbass.src:
- libbass_fx.src:
- randoop.src:
- sox.src:
- virtual-ans.src:
