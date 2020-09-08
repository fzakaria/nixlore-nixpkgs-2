From: "sareyko" <sareyko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Cannot run nixos-rebuild switch
Date: Tue, 08 Sep 2020 14:04:40 +0000
Message-ID: <97433.c688898444@nixpkgs.nixlore.dev>
In-Reply-To: <97433@nixpkgs.nixlore.dev>
References: <97433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97433#issuecomment-688898444
X-GitHub-Login: sareyko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did someone poke inside `bootctl` source/docs on when it does `exit 1`? I'd prefer understanding the exit code instead of just ignoring it…

AFAICT the following two changes in combination changed `bootctl`s behavior to fail when it thinks booting into the "firmware" (BIOS/UEFI setup?) is not possible:

- https://github.com/systemd/systemd/commit/8a96369e0b6e97729e784b04c2ddc176354759ab
- https://github.com/systemd/systemd/commit/002914e6887571388e84a7753bd4deca925ab064

I'm not sure this is intentional.
