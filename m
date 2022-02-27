From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: investigate using jdupes/fdupes to reduce package sizes
Date: Sun, 27 Feb 2022 14:26:32 +0000
Message-ID: <147329.c1053571687@nixpkgs.nixlore.dev>
In-Reply-To: <147329@nixpkgs.nixlore.dev>
References: <147329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147329#issuecomment-1053571687
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk , I do not have `nix.settings.auto-optimise-store` explicitly  set anywhere on my `configuration.nix`. Find reports 48 links in the package `qogir-con-theme` package on my system:

``` console
$ grep auto-optimise-store /alt/nixfiles/hosts/romildo/{,hardware-}configuration.nix

$ find /nix/store/*qogir-icon-theme* -links +2 | wc -l
48
```

So it seems the hard links are there.
