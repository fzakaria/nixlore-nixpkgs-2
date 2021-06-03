From: "zanculmarktum" <zanculmarktum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't set console font in 21.05
Date: Thu, 03 Jun 2021 19:42:39 +0000
Message-ID: <125521.c854129520@nixpkgs.nixlore.dev>
In-Reply-To: <125521@nixpkgs.nixlore.dev>
References: <125521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125521#issuecomment-854129520
X-GitHub-Login: zanculmarktum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, just tested the [b35b0a5](https://github.com/NixOS/nixpkgs/pull/125143/commits/b35b0a5f041cc00e2d38980166e1325585b90e0f), doesn't seem to work.

```
# $(nix-build --no-out-link -E 'with import (builtins.fetchTarball { name = "source"; url = "https://releases.nixos.org/nixos/21.05/nixos-21.05.641.5237039cc1e/nixexprs.tar.xz"; sha256 = "006025hw2613ihh232r09722p5i37mr7an30pq9zpr7crah8pwg5"; }) { }; callPackage (builtins.fetchurl { url = "https://github.com/NixOS/nixpkgs/raw/b35b0a5f041cc00e2d38980166e1325585b90e0f/pkgs/os-specific/linux/kbd/default.nix"; sha256 = "0lv7hkl8j6ryhcmgaz1kzxqxqhajc9wp3ylkv3iyil5cmqj4j9g0"; }) {}')/bin/setfont ter-112n
setfont: ERROR setfont.c:421 kfont_load_font: Unable to find file: ter-112n
```

On the other hand, I've updated the [search-paths.patch](https://github.com/NixOS/nixpkgs/files/6593914/search-paths.txt).

Seems to work.

```
# $(nix-build --no-out-link -E 'with import (builtins.fetchTarball { name = "source"; url = "https://releases.nixos.org/nixos/21.05/nixos-21.05.641.5237039cc1e/nixexprs.tar.xz"; sha256 = "006025hw2613ihh232r09722p5i37mr7an30pq9zpr7crah8pwg5"; }) { }; kbd.overrideAttrs (drv: { patches = (drv.patches or []) ++ [ (builtins.fetchurl { url = "https://github.com/NixOS/nixpkgs/files/6593914/search-paths.txt"; sha256 = "0qvvd3181544pkdhvzgkw12hyv3da3mwylnrdca93fywrya6zk3y"; }) ]; })')/bin/setfont ter-112n
```
