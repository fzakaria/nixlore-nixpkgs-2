From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sane: cleanup & new option
Date: Thu, 02 Dec 2021 13:02:27 +0000
Message-ID: <137028.c984607872@nixpkgs.nixlore.dev>
In-Reply-To: <137028@nixpkgs.nixlore.dev>
References: <137028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137028#issuecomment-984607872
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case, changing `config.hardware.sane.drivers.scanSnap.enable` would trigger a fairly significant amount of builds that (I think) won't be covered by Hydra.

Ah, so am I understanding this correctly, this is proposing wrapping every package that might depend on sane with `saneWrapper`, which means all these packages would need to rebuild whenever you add a new e.g. sane printer driver or change sane in any way.
