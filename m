From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-sharp-2_0: fix with patch from arch
Date: Tue, 18 May 2021 14:43:56 +0000
Message-ID: <123521.c843233369@nixpkgs.nixlore.dev>
In-Reply-To: <123521@nixpkgs.nixlore.dev>
References: <123521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123521#issuecomment-843233369
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123521` at 6e98a27f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- bless
- monodevelop
- supertux-editor

  9 packages built successfully:

- gio-sharp
- gnome-sharp
- gtk-sharp-2_0
- gtk-sharp-beans
- hyena
- mono-addins
- pdfmod
- pinta
- tomboy

--------

Result of `nixpkgs-review pr 123521` at 6e98a27f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- monodevelop
- supertux-editor

  2 packages failed to build:

- bless <https://gist.github.com/fca578bd89ecac1a7411ffcdbd438b65>
- snapdragon-profiler <https://gist.github.com/1abdfaf0c18317b5909be363764d55c5>

  11 packages built successfully:

- dotnetPackages.MonoAddins
- gio-sharp
- gnome-sharp
- gtk-sharp-2_0
- gtk-sharp-beans
- hyena
- mono-addins
- pdfmod
- pinta
- tests.trivial
- tomboy

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gtk-sharp/2.0.nix:39:5:
```
   |
39 |     (fetchpatch {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gtk-sharp/2.0.nix:77:5:
```
   |
77 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gtk-sharp/2.0.nix:73:3:
```
   |
73 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
