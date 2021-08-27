From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/ceph: Add MDS/CephFS test scenario
Date: Fri, 27 Aug 2021 16:17:53 +0000
Message-ID: <135073.c907318532@nixpkgs.nixlore.dev>
In-Reply-To: <135073@nixpkgs.nixlore.dev>
References: <135073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135073#issuecomment-907318532
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add a data point as I recently deployed CephFS myself: I didn't need any `mon.N` sections; my monitors joined the cluster without issue after adding starting the systemd service...

I used the testcase as reference, my only obvious deviation appears to be:
```
# else only binds to :6789 instead of new mon port :3300
global.publicNetwork = "10.0.0.0/24";
```

However, removing this in my running cluster doesn't seem to do anything. If anything, your issue looks like authentication fails and the mds is able to find the mons just fine (might want to verify using `ss` / double check your keyrings)?
