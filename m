From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/networkd: reimplement useDHCP in a sensible way
Date: Mon, 23 May 2022 09:45:14 +0000
Message-ID: <167327.c1134440600@nixpkgs.nixlore.dev>
In-Reply-To: <167327@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327#issuecomment-1134440600
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I see:
```
dhcpcd[38576]: read_config: /etc/dhcpcd.conf: No such file or directory
```
I think the only relevant option I have is auto-generated:
```
  networking.useDHCP = lib.mkDefault true;
```
(in particular, no networkd)

EDIT: I'm also suspicious of some lesser regression in behavior since 21.11 (in this config), but I haven't had time to look deeper so far.
