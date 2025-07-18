From: "msyds" <msyds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-engines.table-other does not work
Date: Fri, 18 Jul 2025 00:25:17 +0000
Message-ID: <126748.c3086056805@nixpkgs.nixlore.dev>
In-Reply-To: <126748@nixpkgs.nixlore.dev>
References: <126748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126748#issuecomment-3086056805
X-GitHub-Login: msyds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue is still applicable in 2025 }:). However, I believe I've found the problem. It looks like the fcitx5 module providing the table engine comes from the addon [`fcitx5-chinese-addons`](https://github.com/fcitx/fcitx5-chinese-addons). I came to this conclusion after investigating [Debian's fcitx5 packages](https://packages.debian.org/bullseye/fcitx5-table).

Installing `fcitx5-chinese-addons` alongside `fcitx5-table-other` gave me access to the originally desired input methods:

```nix
i18n.inputMethod = {
  enable = true;
  type = "fcitx5";
  fcitx5.addons = with pkgs; [
    fcitx5-table-other
    libsForQt5.fcitx5-chinese-addons
  ];
};
```

As far as I can tell, `fcitx5-table-other` provides zero functionality in absence of `fcitx5-chinese-addons`, and the former should thus depend on the latter.
