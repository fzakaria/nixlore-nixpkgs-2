From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/ceph: Add MDS/CephFS test scenario
Date: Tue, 28 Sep 2021 11:24:14 +0000
Message-ID: <135073.c929098417@nixpkgs.nixlore.dev>
In-Reply-To: <135073@nixpkgs.nixlore.dev>
References: <135073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135073#issuecomment-929098417
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the mds service fails to start after the crash (as seen in the top post), because it fails to authenticate with the mon. This is the actual issue I had in mind.

```
ceph-mds[879]: 2021-09-28T11:21:08.180+0000 7fbb812c3640 -1 monclient(hunting): handle_auth_bad_method server allowed_methods [2] but i only support [2]
ceph-mds[879]: failed to fetch mon config (--no-mon-config to skip)
```
