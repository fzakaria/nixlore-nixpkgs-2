From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Sat, 09 Apr 2022 20:47:43 +0000
Message-ID: <167181.c1094122022@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1094122022
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By letting the raspberry compile for a while, I've narrowed the bisect to these possible first bad commits:

3e14325191a9b17ea0d175beb4e6d161e54d3bb9 zlib: 1.2.11 -> 1.2.12 (security, CVE-2018-25032)
439acd69876c3a7d270aaec2e7f73c54a73e799b zlib: add patches to fix CVE-2018-25032

[bisect3.log](https://github.com/NixOS/nixpkgs/files/8457729/bisect3.log)

Looks like it started with one of the zlib fixes for CVE-2018-25032 that were committed by @mweinelt and others about 9 days ago, which might match when rebuilds started to fail for me. Not sure what to do now, or whether testing the `xsltproc` patch would make sense (since `update-mime-database` also sometimes segfaults).
