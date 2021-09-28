From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/ceph: Add MDS/CephFS test scenario
Date: Tue, 28 Sep 2021 11:23:29 +0000
Message-ID: <135073.rc717477183@nixpkgs.nixlore.dev>
In-Reply-To: <135073.rc717263523@nixpkgs.nixlore.dev>
References: <135073@nixpkgs.nixlore.dev> <135073.rc717263523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135073#discussion_r717477183
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-multi-node.nix b/nixos/tests/ceph-multi-node.nix
> @@ -198,6 +202,31 @@ let
> [...]
> +        "ceph auth get-or-create mds.${cfg.monA.name} mon 'profile mds' mgr 'profile mds' mds 'allow *' osd 'allow *' > /var/lib/ceph/mds/ceph-${cfg.monA.name}/keyring",
> +        "chown -R ceph:ceph /var/lib/ceph/mds",
> +        # Run ceph-mds once to connect it to a mon, otherwise it errors out. Are we missing [mon.N] sections in ceph.conf?
> +        #   ceph-mds[881]: failed to fetch mon config (--no-mon-config to skip)
> +        #"ceph-mds --cluster ceph -i ${cfg.monA.name} -m ${cfg.monA.ip}:6789",
> +        "systemctl start ceph-mds.target",
> +    )
> +    monA.wait_for_unit("ceph-mds@${cfg.monA.name}.service")

Thanks, applied!
