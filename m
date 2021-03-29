From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox and Thinderbird misuse `config`
Date: Mon, 29 Mar 2021 21:50:51 +0000
Message-ID: <117983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117983
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`config.i18n.defaultLocale` is a NixOS option

https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/nixos/modules/config/i18n.nix#L26

which is used in nixpkgs by Firefox and Thundebird
where `config` is not the top-level NixOS config but its `config.nixpkgs.config`

https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/pkgs/applications/networking/mailreaders/thunderbird-bin/68.nix#L61
https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/pkgs/applications/networking/browsers/firefox-bin/default.nix#L52

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117983
