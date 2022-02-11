From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyasn: init at 1.6.1
Date: Fri, 11 Feb 2022 06:52:03 +0000
Message-ID: <158130.r879820444@nixpkgs.nixlore.dev>
In-Reply-To: <158130@nixpkgs.nixlore.dev>
References: <158130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158130#pullrequestreview-879820444
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code looks good

Builds, works

Tested as described in README:

```
[davidak@gaming:~/code/nixpkgs]$ nixpkgs-review pr 158130
...

[nix-shell:~/.cache/nixpkgs-review/pr-158130]$ pyasn_util_download.py --latest
Connecting to ftp://archive.routeviews.org
Finding most recent archive in /bgpdata/2022.02/RIBS ...
Downloading ftp://archive.routeviews.org//bgpdata/2022.02/RIBS/rib.20220211.0600.bz2
 100%, 12830KB/s
Download complete.

[nix-shell:~/.cache/nixpkgs-review/pr-158130]$ pyasn_util_convert.py --single rib.20220211.0600.bz2 ipasn_20220211.0600.dat
Parsing MRT/RIB archive ..  MrtTD2Record (PEER-INDEX-TABLE, collector 2162111334, 78 peers)
  MRT record 100000 @12s
  MRT record 200000 @24s
  MRT record 300000 @36s
  MRT record 400000 @48s
  MRT record 500000 @60s
  WARNING: repeated prefix '168.232.84.0/23' maps to different origin (264562 vs 263562)
  WARNING: repeated prefix '177.73.70.0/24' maps to different origin (52698 vs 1)
  MRT record 600000 @72s
  MRT record 700000 @85s
  MRT record 800000 @98s
  MRT record 900000 @111s
IPASN database saved (931442 IPV4 + 0 IPV6 prefixes)

[nix-shell:~/.cache/nixpkgs-review/pr-158130]$ nix-shell -p 'python3.withPackages(ps: with ps; [ pyasn ])'
this derivation will be built:
  /nix/store/ksrkic220px1h4y7z1wgiym959vp0prs-python3-3.9.10-env.drv
building '/nix/store/ksrkic220px1h4y7z1wgiym959vp0prs-python3-3.9.10-env.drv'...
created 239 symlinks in user environment
created 239 symlinks in user environment

[nix-shell:~/.cache/nixpkgs-review/pr-158130]$ python
Python 3.9.10 (main, Jan 13 2022, 23:32:03) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pyasn
>>> asndb = pyasn.pyasn('ipasn_20220211.0600.dat')
>>> asndb.lookup('8.8.8.8')
(15169, '8.8.8.0/24')
>>> asndb.get_as_prefixes(1128)
{'131.180.0.0/16', '130.161.0.0/16', '145.94.0.0/16'}
```

Thanks for the contribution! :sparkles:

Reviewed-by: davidak <davidak@users.noreply.github.com>
