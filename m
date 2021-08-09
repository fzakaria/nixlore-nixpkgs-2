From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: systemd unit hardening of exporters
Date: Mon, 09 Aug 2021 10:55:16 +0000
Message-ID: <133189.c895128030@nixpkgs.nixlore.dev>
In-Reply-To: <133189@nixpkgs.nixlore.dev>
References: <133189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133189#issuecomment-895128030
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we add AF_UNIX as default instead of adding it to every other exporter?

A Prometheus exporter should not require `AF_UNIX` (or `AF_NETLINK` for wireguard) by default as most exporters only expose a HTTP webpage. I prefer to add it explicitly to make clear which exporter requires it to collect data.
