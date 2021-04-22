From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iSCSI HA storage cluster/SAN: drbd, pacemaker, corosync, iSCSI LIO
Date: Thu, 22 Apr 2021 20:00:52 +0000
Message-ID: <119904.c825146248@nixpkgs.nixlore.dev>
In-Reply-To: <119904@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904#issuecomment-825146248
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be backward compatible in that it calls out to the correct version binary:
```
# drbdadm -v adjust all
drbdsetup-84 new-resource r0
drbdsetup-84 new-minor r0 0 0
drbdmeta 0 v08 /dev/md127 internal apply-al
drbdsetup-84 attach 0 /dev/md127 /dev/md127 internal
drbdsetup-84 connect r0 ipv4:192.168.1.2:7789 ipv4:192.168.1.2:7789 --protocol=C
```
