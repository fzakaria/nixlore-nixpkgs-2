From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-01-05
Date: Fri, 06 Jan 2023 12:04:16 +0000
Message-ID: <209180.c1373545987@nixpkgs.nixlore.dev>
In-Reply-To: <209180@nixpkgs.nixlore.dev>
References: <209180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209180#issuecomment-1373545987
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin is in big trouble, even after a few retries:
- [x] some `dejagnu` on aarch64-darwin: https://hydra.nixos.org/build/204316848
  https://github.com/NixOS/nixpkgs/pull/210058
- [x] `stdenv` on x86_64-darwin &ndash; doesn't show well on Hydra, locally I get
  ```
  error: output '/nix/store/rvxxk1i3fqwvsxqyik5bk1s0zrphhh5d-stdenv-darwin' is not allowed to refer to the following paths:
         /nix/store/gd8ya01x7zk5lkwg261c1xqs1cfgf0q4-libiconv-50
         /nix/store/q1rxhs1frlznc1x1y0lqmgh5rlp2w3vs-gettext-0.21
         /nix/store/rsl77yd5mm22gvlrdqhqdva8n4axb1p8-bootstrap-tools
  ```
- [x] `mesa` on x86_64-darwin
  https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/16995#note_1713057
- [x] `qt5.qtbase` on x86_64-darwin (probably on both darwins): https://hydra.nixos.org/build/204560458
  WIP: https://github.com/NixOS/nixpkgs/pull/210062
