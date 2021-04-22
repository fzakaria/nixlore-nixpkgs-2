From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 15.2.10 -> 16.2.1
Date: Thu, 22 Apr 2021 16:30:06 +0000
Message-ID: <120071.c824995099@nixpkgs.nixlore.dev>
In-Reply-To: <120071@nixpkgs.nixlore.dev>
References: <120071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120071#issuecomment-824995099
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deployed this to my test cluster:

```
[lukegb@blade-janeway:~]$ sudo ceph status
  cluster:
    id:     521a59a5-a597-4432-b248-1ecd3c76ca4c
    health: HEALTH_WARN
            mon is allowing insecure global_id reclaim
            Module 'restful' has failed dependency: No module named 'OpenSSL'
 
  services:
    mon: 3 daemons, quorum blade-janeway,blade-paris,blade-tuvok (age 11m)
    mgr: blade-paris(active, since 10m), standbys: blade-tuvok, blade-janeway
    mds: cephfs:1 {0=blade-janeway=up:active}
    osd: 6 osds: 6 up (since 10m), 6 in (since 5w)
    rgw: 1 daemon active (blade-tuvok)
 
  task status:
 
  data:
    pools:   12 pools, 305 pgs
    objects: 821.75k objects, 1.0 TiB
    usage:   3.1 TiB used, 7.8 TiB / 11 TiB avail
    pgs:     305 active+clean
 
  io:
    client:   63 MiB/s rd, 111 KiB/s wr, 521 op/s rd, 13 op/s wr
 

[lukegb@blade-janeway:~]$ sudo ceph version
ceph version 16.2.1 (afb9061ab4117f798c858c741efa6390e48ccf10) pacific (stable)
```

Should we add the pyOpenSSL dep so restful works? Otherwise, things seem to work.
