From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: remove opencv to improve build time
Date: Fri, 02 Jun 2023 11:53:13 +0000
Message-ID: <235481.c1573611962@nixpkgs.nixlore.dev>
In-Reply-To: <235481@nixpkgs.nixlore.dev>
References: <235481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235481#issuecomment-1573611962
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for this PR!

I'll just note that `opencvWithoutCuda` probably would have worked as well, in the sense that `opencv4`'s direct dependency on `enableCuda` is likely the only source of hash instability, e.g.:

```bash
❯ nix path-info --derivation --impure --expr 'with import (builtins.getFlake "nixpkgs") { }; libreoffice'
/nix/store/p3masl9pgdl41jxkxa0nv6scmal8980y-libreoffice-7.4.6.2-wrapped.drv
❯ nix path-info --derivation --impure --expr 'with import (builtins.getFlake "nixpkgs") { config.cudaSupport = true; config.allowUnfree = true; }; libreoffice'
/nix/store/jwh9cwal02cdy6sgqvx3adfnklxp99l2-libreoffice-7.4.6.2-wrapped.drv
❯ nix path-info --derivation --impure --expr 'with import (builtins.getFlake "nixpkgs") { config.cudaSupport = true; config.allowUnfree = true; overlays = [ (final: prev: { opencv4 = prev.opencv4.override { enableCuda = false; }; } ) ]; }; libreoffice'
/nix/store/p3masl9pgdl41jxkxa0nv6scmal8980y-libreoffice-7.4.6.2-wrapped.drv
```

Not sure which workaround* is cleaner.
For documentation purposes: the "proper"* solution to this issue probably would have been [grafting](https://github.com/NixOS/nixpkgs/pull/10851) if only we were ready to use it
