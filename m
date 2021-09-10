From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Fri, 10 Sep 2021 14:48:54 +0000
Message-ID: <136897.c916962361@nixpkgs.nixlore.dev>
In-Reply-To: <136897@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#issuecomment-916962361
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 136897`
fails with
```
error: builder for '/nix/store/ykv74d8kvzmxbbljk7rg8h7mp5pdxx6k-dcp9020cdw-cupswrapper-1.1.2-1.drv' failed with exit code 1;
       last 2 log lines:
       > unpacking sources
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/ykv74d8kvzmxbbljk7rg8h7mp5pdxx6k-dcp9020cdw-cupswrapper-1.1.2-1.drv'.
error: builder for '/nix/store/id2y727sjgcw5q73i3bpwk28qvsyxyhv-dcp9020cdw-lpr-1.1.2-1.drv' failed with exit code1;
       last 2 log lines:
       > unpacking sources
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/id2y727sjgcw5q73i3bpwk28qvsyxyhv-dcp9020cdw-lpr-1.1.2-1.drv'.
error: 2 dependencies of derivation '/nix/store/rmnifvyfhhndgxpyv1b3z3afrixhklps-review-shell.drv' failed to build
```
https://github.com/NixOS/nixpkgs/pull/136897#discussion_r702991214
https://github.com/NixOS/nixpkgs/pull/136897#discussion_r702991057
these will fix it

fyi you can build the package by doing 
```
nix-build '.' -A dcp9020cdw-cupswrapper
nix-build '.' -A dcp9020cdwlpr
```
