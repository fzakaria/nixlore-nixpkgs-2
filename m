From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Enable networkd by default
Date: Sun, 08 Oct 2023 01:34:10 +0000
Message-ID: <202488.c1751886394@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488#issuecomment-1751886394
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohh, here's a fun one! I switched a machine to networkd and its DHCP-assigned IPv4 address changed **even though** this machine's MAC address has a static address reservation configured on the DHCP server (Kea). This happened because the DHCP Client ID changed when switching to networkd. I don't think we can do anything to fix this, but we should mention it in the upgrade instructions when networkd becomes the default.

---

**[EDIT to avoid notification spam]** I think my container issues are caused by enabling systemd-resolved on the host. These are declarative containers with the default `networking.useHostResolvConf` value (`true`). Whereas `resolv.conf` previously pointed to nameservers on the network that the container could reach, it now points at `127.0.0.53`, but `resolved` is not running in the container, it's running on the host.
