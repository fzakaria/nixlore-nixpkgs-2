From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: systemd unit hardening of exporters
Date: Wed, 20 Oct 2021 13:52:18 +0000
Message-ID: <133189.c947689219@nixpkgs.nixlore.dev>
In-Reply-To: <133189@nixpkgs.nixlore.dev>
References: <133189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133189#issuecomment-947689219
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This also breaks the node-exporter filesystem exporter for anything mounted under /home. ProtectHome needs to be set to false, or possibly some read-only state?
> 
> The filesystem export works for `/home` for me with `ProtectHome=true`. Can you expand on your issue?

The problem affects any filesystem mounted under /home, i.e. /home/foo, /home/.zfs/snapshot automounts, or similar. It does not affect /home itself; that directory entry is part of /, so it's still readable even with ProtectHome enabled.
