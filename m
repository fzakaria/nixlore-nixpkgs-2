From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Mon, 02 Feb 2026 11:26:56 +0000
Message-ID: <225601.c3834557076@nixpkgs.nixlore.dev>
In-Reply-To: <225601@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#issuecomment-3834557076
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS doesn't want you to know this, but you can open a port yourself by simply calling iptables (or nixos-firewall-tool) directly from whatever service you would use to choose a port at runtime, just like firewall.service does :)

I know, but there is a reason for that. It is discouraged to rely on one specific firewall implementation like `iptables` in a NixOS module because NixOS supports different firewalls like `nftables` and `firewalld` and might support more in the future, therefore I only mentioned `nixos-firewall-tool` because it's better to use a `networking.firewall.backend` **_agnostic_** abstraction like `nixos-firewall-tool` or something similar that I don't know about that might exist.
