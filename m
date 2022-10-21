From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eog: add libjxl for jpegxl support
Date: Fri, 21 Oct 2022 06:15:48 +0000
Message-ID: <197005.c1286507759@nixpkgs.nixlore.dev>
In-Reply-To: <197005@nixpkgs.nixlore.dev>
References: <197005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197005#issuecomment-1286507759
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, NixOS does not support just installing libraries and having programs find them, see https://nixos.wiki/wiki/FAQ#I_installed_a_library_but_my_compiler_is_not_finding_it._Why.3F.

Specifically, for this to work, we need:

- Building gdk-pixbuf module for libjxl https://github.com/NixOS/nixpkgs/blob/0b8181e2640ddb98ac1c4e76cd5e8e68dde4dd79/pkgs/development/libraries/libjxl/default.nix#L135
- Support for merging/multiple GDK pixbuf caches: https://github.com/NixOS/nixpkgs/pull/153275
- Adding `libjxl` as a dependency to `eog` and all other programs that want to use it.

See also the same thing for [webp](https://github.com/NixOS/nixpkgs/issues/196428) and [avif](https://github.com/NixOS/nixpkgs/pull/102189) codecs and [geeqie program](https://github.com/NixOS/nixpkgs/issues/182594).
