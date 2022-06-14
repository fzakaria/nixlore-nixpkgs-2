From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config and networkd interact badly with virtual interfaces
Date: Tue, 14 Jun 2022 16:31:25 +0000
Message-ID: <172107.c1155429681@nixpkgs.nixlore.dev>
In-Reply-To: <172107@nixpkgs.nixlore.dev>
References: <172107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172107#issuecomment-1155429681
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can somewhat work around this by disabling DNS management, but it breaks some of the things that people want most out of Tailscale (split DNS support, automatic DNS names for tailscale peers, TLS certs for tailscale peers). We might as well tell people to not use VPN software on NixOS :/

It's fairly normal for VPN software to want to manage DNS to some extent, and the modern way to do that is to configure systemd-resolved so that things like split DNS work gracefully. The problem here is that nixos-generate-config indiscriminately grabs ownership of all network interfaces on the system, which leads to other software like resolved refusing to let anyone else manage that interface's configuration.
