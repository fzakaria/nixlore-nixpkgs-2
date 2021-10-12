From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: improved swtpm support
Date: Tue, 12 Oct 2021 15:07:05 +0000
Message-ID: <141242.c941101088@nixpkgs.nixlore.dev>
In-Reply-To: <141242@nixpkgs.nixlore.dev>
References: <141242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141242#issuecomment-941101088
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO `$out/etc/swtpm-localca.conf` already makes very little sense, we use `/etc` on NixOS. Ideally we fix this by preventing `swtpm` from looking into `$out` for configuration and state files altogether and instead provide a proper configuration in the nixos module which points it to a proper state directory (created by `systemd.tmpfiles`?) via `environment.etc` or a file passed at the command line (if possible).

Makes sense. However I think this PR is mostly for the `virtualisation.libvirtd` module changes than the `swtpm` changes (that are the bare minimum to make it work correctly).

Maybe we could just add a TODO comment on the `swtpm` derivation that we need to create a proper module later, and this could be created in another PR?
