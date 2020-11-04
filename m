From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 92: aerospike-server-4.2.0.4: 1 advisory [9.8]
Date: Wed, 04 Nov 2020 20:40:06 +0000
Message-ID: <96781.c721963247@nixpkgs.nixlore.dev>
In-Reply-To: <96781@nixpkgs.nixlore.dev>
References: <96781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96781#issuecomment-721963247
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs to bump to 4.9.0.10 at a min - but the submodule modules/common appears to be broken past tags/4.2.0.

```
[red@evil:~/projects/aerospike-server]$ git checkout tags/4.2.0.7
Previous HEAD position was 537fc25 AER-5908 - fixed single-bin memory leak in UDF cache.
HEAD is now at 6efb5fe AER-5908 - properly handle old bin values during UDF operations.

[red@evil:~/projects/aerospike-server]$ git submodule update

[red@evil:~/projects/aerospike-server]$ git checkout tags/4.2.0.8
M       modules/common
Previous HEAD position was 6efb5fe AER-5908 - properly handle old bin values during UDF operations.
HEAD is now at dfdfe9e AER-5911 - Fixed race caused by recycling duplicate resolution (destination) fabric message for replica write/ping.

[red@evil:~/projects/aerospike-server]$ git submodule update
fatal: remote error: upload-pack: not our ref 767777a3e3459f6ea9082a479e0adcaa0aa8766b
fatal: the remote end hung up unexpectedly
Fetched in submodule path 'modules/common', but it did not contain 767777a3e3459f6ea9082a479e0adcaa0aa8766b. Direct fetching of that commit failed.
```

This is how other distro versions sit:
```
  3.13.0.9: funtoo_1.4
  3.14.0.2: aur
  3.14.1.8: funtoo_1.4
  3.15.1.4: funtoo_1.4
  3.16.0.6: funtoo_1.4
  4.0.0.1: funtoo_1.4
  4.0.0.4: funtoo_1.4
  4.1.0.1: liguros_21_1, liguros_20_7, gentoo, funtoo_1.4
  4.2.0.4: nix_unstable, nix_stable
  5.2.0.2: wikidata
  9999: liguros_21_1, liguros_20_7, gentoo, funtoo_1.4
```




@kalbasit  - Can you please take a look at this as the maintainer and let us know how you think it's best to proceed?

Thanks
