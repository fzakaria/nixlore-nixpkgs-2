From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Integrated keyboard doesn't work on Braswell device
Date: Wed, 27 Oct 2021 20:47:42 +0000
Message-ID: <143223.c953298707@nixpkgs.nixlore.dev>
In-Reply-To: <143223@nixpkgs.nixlore.dev>
References: <143223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143223#issuecomment-953298707
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assumed it was stuck in `stage-1`, I don't see why I assumed this.

I guess enabling it is okay... Though I don't like how this seems to be an issue that is becoming more and more common, drivers either working only built-in, or only as modules, due to misbehaviour.

Enabling it would be done [around here](https://github.com/NixOS/nixpkgs/blob/50f7368e8cee2741dd73c848b8cfda98c7581cae/pkgs/os-specific/linux/kernel/common-config.nix#L803-L804). With the reasoning behind enabling as built-in. [*found in Linux kernels: 3.19, 4.0–4.20, 5.0–5.14, 5.15-rc+HEAD*](https://cateee.net/lkddb/web-lkddb/PINCTRL_CHERRYVIEW.html), no need to gate behind specific kernel versions I suppose.
