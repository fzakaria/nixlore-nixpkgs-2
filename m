From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `dhcpServerStaticLeaseConfig` option
Date: Tue, 30 Nov 2021 09:22:57 +0000
Message-ID: <145183.c982442769@nixpkgs.nixlore.dev>
In-Reply-To: <145183@nixpkgs.nixlore.dev>
References: <145183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145183#issuecomment-982442769
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to a comment in the referenced upstream issue, this works now. Apparently, the client has to set `ClientIdentifier=` to `mac`; the default is `duid`:

https://github.com/NixOS/nixpkgs/blob/ce81231420ec3499ac4e8f31076cc9425dbf90f3/nixos/tests/systemd-networkd-dhcpserver-static-leases.nix#L57

I also added a comment to the `dhcpServerStaticLeaseConfig`:

https://github.com/NixOS/nixpkgs/blob/ce81231420ec3499ac4e8f31076cc9425dbf90f3/nixos/modules/system/boot/networkd.nix#L1186-L1187

Additionally, I created a dedicated test `systemd-networkd-dhcpserver-static-leases` instead of modifying the `systemd-networkd-dhcpserver` test.
