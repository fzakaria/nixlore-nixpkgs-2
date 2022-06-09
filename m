From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] asterisk: 16.25.1 -> 16.26.1, 18.11.1 -> 18.12.1, 19.3.1 -> 19.4.1
Date: Thu, 09 Jun 2022 14:18:52 +0000
Message-ID: <175717.c1151180695@nixpkgs.nixlore.dev>
In-Reply-To: <175717@nixpkgs.nixlore.dev>
References: <175717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175717#issuecomment-1151180695
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-package-updates

* Notifying another maintainer: @auntieNeo

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86-64
- [x] executables tested on x86-64: *only `asterisk` of version 18.12*
- [ ] all depending packages build

##### Comments

I tested the "default" asterisk (per the asterisk NixOS module) with iaxmodem to send/receive some faxes.  This involves not very many asterisk modules -- my config is disabling most modules -- but a bigger dialplan (`extensions.conf`) using functions like `Busy`, `Wait`, `Anster`, `Playback`, `Goto`, `Dial`.  Hence I can report that the core functionality of Asterisk 18.12 is working fine!

##### Result of `nixpkgs-review pr 175717` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- asterisk (asterisk-lts ,asterisk-stable ,asterisk_18)
- asterisk-module-sccp
- asterisk_16
- asterisk_19
