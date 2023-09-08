From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Include note about systemd default watchdog reboot time
Date: Fri, 08 Sep 2023 15:10:59 +0000
Message-ID: <254056.c1711825211@nixpkgs.nixlore.dev>
In-Reply-To: <254056@nixpkgs.nixlore.dev>
References: <254056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254056#issuecomment-1711825211
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related issue: https://github.com/NixOS/nixpkgs/issues/249388

On an RPi, the bcm2835 system watchdog can only have a timeout of up to ~15 seconds. This leads to a confusing error message (and failure of the watchdog by default) if something hangs during reboot: `Failed to set timeout to 10min: Invalid argument`, since that `10min` doesn't seem to be set anywhere in NixOS.

This just adds a brief sentence helping users figure out why they might see this error.
