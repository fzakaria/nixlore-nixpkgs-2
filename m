From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ups: add options for essential config files
Date: Sun, 10 Dec 2023 22:05:03 +0000
Message-ID: <213006.c1849101140@nixpkgs.nixlore.dev>
In-Reply-To: <213006@nixpkgs.nixlore.dev>
References: <213006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213006#issuecomment-1849101140
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dcarosone Can you help me better understand your setup and what you intend for it to do?

If that's your only config and you didn't manually create any config files, then you would have been missing `upsd.conf`, `upsd.users`, and `upsmon.conf`. Your UPS would be configured for `upsdrvctl`, but if neither `upsd` nor `upsmon` are configured, how are you using your UPS?

Regarding the options: This module exposes options for NUT (Network UPS Tools) services and their config files. You can find information about them in their man pages (`nut.conf(5)`, `upsd(8)`, there are a lot of them). The descriptions of the module options refer to the relevant man pages. While the module aims to include relevant documentation, you may need to read the NUT documentation to fully understand how the various NUT components interact. For example, users must be configured in order to use `upsd` to query UPS status, and monitors must be configured for `upsmon` to act on events.
