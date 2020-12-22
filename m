From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Tue, 22 Dec 2020 10:17:08 +0000
Message-ID: <107382.c749465212@nixpkgs.nixlore.dev>
In-Reply-To: <107382@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#issuecomment-749465212
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shower thought: Do we copy and apply all udev rules into initrd?

I'm a bit worried about `70-persistent-net.rules`-style udev rules not getting applied before dhcpcd starts doing its thing. Such a rule is mentioned as an example in `nixos/modules/services/hardware/udev.nix` for `services.udev.extraRules`

The `systemd-udev-settle.service` might be what's preventing this from happening for now.

We should add a test for this, to ensure it keeps working.
