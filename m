From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.14.0 -> 2.14.2
Date: Mon, 24 Oct 2022 12:37:05 +0000
Message-ID: <197523.c1288970935@nixpkgs.nixlore.dev>
In-Reply-To: <197523@nixpkgs.nixlore.dev>
References: <197523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197523#issuecomment-1288970935
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/compare/2.14.0...2.14.1) look mostly uninteresting to us, except for:

- [UB fix](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/7dfde9b736c3405a519b570586a30d36664058af) – would be nice to have.
- [Fix for font path remapping](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/fc0e9a78d2fe3b26f0b93c2a99b160e75e2a9f89) – this has been broken for a long time so not really critical.
- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/0825a178e82c58ae97e908d49e5ad7abe88ed7f5 will **most likely take precedence over the setting from our module**. We likely need to replace https://github.com/NixOS/nixpkgs/blob/d765b3576f3afc8e3b1c66026e9597eceaf492df/nixos/modules/config/fonts/fontconfig.nix#L70-L72 with unlinking `10-yes-antialias.conf` and linking `10-no-antialias.conf` in [`confPkg`](https://github.com/NixOS/nixpkgs/blob/d765b3576f3afc8e3b1c66026e9597eceaf492df/nixos/modules/config/fonts/fontconfig.nix#L183-L184) when `cfg.antialias` is `false`.
- Ditto for https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/2b6afa02ab2b7dd3796a48cf47896c4c6de4d6ba
