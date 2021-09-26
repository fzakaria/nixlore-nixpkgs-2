From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Sun, 26 Sep 2021 22:47:30 +0000
Message-ID: <121711.c927385265@nixpkgs.nixlore.dev>
In-Reply-To: <121711@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#issuecomment-927385265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried rebasing this and the issue with hardcoded paths happens even without opening any files – if the path in settings (`~/.config/inkscape/extensions/textext/config.json`) is GC’d, the extension will complain:

```
Command /nix/store/cyw4szxxaibdd3jayjf5r18cagjm4kb2-texlive-combined-basic-2021.20210408/bin/lualatex tmp.tex -interaction=nonstopmode -halt-on-error failed: [Errno 2] No such file or directory: '/nix/store/cyw4szxxaibdd3jayjf5r18cagjm4kb2-texlive-combined-basic-2021.20210408/bin/lualatex'
```
