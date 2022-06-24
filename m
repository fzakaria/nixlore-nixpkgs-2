From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: remove network-setup unit if unused
Date: Fri, 24 Jun 2022 17:08:44 +0000
Message-ID: <176379.c1165768389@nixpkgs.nixlore.dev>
In-Reply-To: <176379@nixpkgs.nixlore.dev>
References: <176379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176379#issuecomment-1165768389
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which features and conditions do you mean?

To reiterate: this patch results in an invalid systemd service configuration when: 1. systemd-networkd is not used 2. resolvconf is not enabled 3. no default gateway is configured.  The systemd service configuration is invalid because an enabled service ("network-local-commands") bindsTo a non-existing service ("network-setup").

The simplest fix seems to be to `mkIf` both `networkSetup` and `networkLocalCommands` with the same condition.  What am I missing here?
