From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox guest data loss/corruption after host kernel update
Date: Mon, 04 Jul 2022 20:13:14 +0000
Message-ID: <179210.c1174252067@nixpkgs.nixlore.dev>
In-Reply-To: <179210@nixpkgs.nixlore.dev>
References: <179210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179210#issuecomment-1174252067
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the linux kernel tree to find https://github.com/torvalds/linux/commit/6e8ec2552c7d13991148e551e3325a624d73fac6 as the cause for the guest data corruption.  Googling the commit's hash leads to this issue https://www.virtualbox.org/ticket/20914 in the VirtualBox bug tracker.  According to the information therein, the bug only occurs on some CPU models.

The issue there also contains two patches:

* https://www.virtualbox.org/raw-attachment/ticket/20914/vbox-linux-5.18.patch from https://www.virtualbox.org/ticket/20914#comment:5

  This one fixes the problem on linux 5.18.  It got already included in nixpkgs' master branch with https://github.com/NixOS/nixpkgs/pull/175507/commits/9c8132494fbfb6c5cf09767b18d703103d067a17 .  It is on it's way to being backported to NixOS 22.05 with https://github.com/NixOS/nixpkgs/pull/177413 .
  Note that this patch contains several `#if RTLNX_VER_MIN(5,18,0)` clauses and does not fix the problem on earlier LTS kernel versions.

* https://www.virtualbox.org/raw-attachment/ticket/20914/vbox-linux-5.19.patch from https://www.virtualbox.org/ticket/20914#comment:15

  This one fixes the problem on linux 5.18+, but also on LTS kernel versions.

I tested the following combinations with `nixos-unstable` (currently on https://github.com/NixOS/nixpkgs/commit/0ea7a8f1b939d74e5df8af9a8f7342097cdf69eb , where VirtualBox 6.1.34 with `linux-5.18.patch` and linux 5.15.51 are used by default):

 VirtualBox version & patch  | 5.4.202 | 5.10.127 | 5.15.51 | 5.18.8
-----------------------------|:-------:|:--------:|:-------:|:------:
 6.1.34 + `linux-5.18.patch` | OK      | buggy    | buggy   | OK
 6.1.34 + `linux-5.19.patch` | OK      | OK       | OK      | OK

I also tested the following combinations with `nixos-22.05` (currently on https://github.com/NixOS/nixpkgs/commit/915f5a5b3cc4f8ba206afd0b70e52ba4c6a2796b , where VirtualBox 6.1.30 and linux 5.15.49 are used by default):

 VirtualBox version & patch  | 5.4.200 | 5.10.124 | 5.15.49 | 5.18.6
-----------------------------|:-------:|:--------:|:-------:|:------------:
 6.1.30                      | OK      | buggy    | buggy   | won't build
 6.1.34 + `linux-5.18.patch` | OK      | buggy    | buggy   | OK
 6.1.34 + `linux-5.19.patch` | OK      | OK       | OK      | OK

To replace VirtualBox 6.1.30 with 6.1.34, I cherry-picked https://github.com/NixOS/nixpkgs/pull/177413/commits/5a59b5c182fbfbf5d35b1dbe9aa47c463668d320 .
All tests have been performed on an Intel Core i5-4460 as host, by repeatedly writing/reading 4GiB of random data onto/from a virtual hard disk.

Based on these tests, I suggest to use VirtualBox 6.1.34 with the `vbox-linux-5.19.patch` in NixOS 22.05 and in NixOS unstable, as currently, both channels will exhibit the bug in their default configurations (i.e., with kernel 5.15).  I will submit a pull request for master shortly.
