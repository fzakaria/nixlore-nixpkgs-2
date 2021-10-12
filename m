From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: improved swtpm support
Date: Tue, 12 Oct 2021 11:44:03 +0000
Message-ID: <141242.c940932133@nixpkgs.nixlore.dev>
In-Reply-To: <141242@nixpkgs.nixlore.dev>
References: <141242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141242#issuecomment-940932133
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO `$out/etc/swtpm-localca.conf` already makes very little sense, we use `/etc` on NixOS. Ideally we fix this by preventing `swtpm` from looking into `$out` for configuration and state files altogether and instead provide a proper configuration in the nixos module which points it to a proper state directory (created by `systemd.tmpfiles`?) via `environment.etc` or a file passed at the command line (if possible).
