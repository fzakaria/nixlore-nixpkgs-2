From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generate metadata for mapping makeWrapper, makeBinaryWrapper, etc. to wrapped executables
Date: Mon, 16 May 2022 17:23:41 +0000
Message-ID: <173289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173289
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status quo:
1. resholve uses [binlore](https://github.com/NixOS/nixpkgs/blob/0659e76d17ec294b07bd78e6f071ef360b89b73d/pkgs/development/tools/analysis/binlore/default.nix) to [collect some information about executables](https://github.com/NixOS/nixpkgs/blob/0659e76d17ec294b07bd78e6f071ef360b89b73d/pkgs/development/misc/resholve/resholve-utils.nix#L87).
2. part of this analysis [maps Shell wrappers to wrapped executables by parsing the exec out of the Shell wrapper](https://github.com/abathur/binlore/blob/58f0ecfcf5ca827c127ab08700a491a1609ed569/execers.yall#L14-L41) in order to associate information derived from the executable with the wrapper as well.

As `makeBinaryWrapper` becomes more common (which I agree should happen), more and more of these won't get associated properly.

I don't really _want_ to parse the information in the first place, so I'd be pretty happy if we could hammer out a metadata format that maps wrappers to wrapped executables, and have the existing wrapper-generating functions append it to a well-known file path at build time. 

Mentioning people most-involved in makeBinaryWrapper issues/PRs, but feel free to unsub :) @bergkvist @ncfavier @roberth @doronbehar @pennae @tfc @thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173289
