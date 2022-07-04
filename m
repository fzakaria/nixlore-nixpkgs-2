From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: guest troubles in Virtualbox after updating host to 22.05
Date: Mon, 04 Jul 2022 20:54:11 +0000
Message-ID: <177911.c1174337352@nixpkgs.nixlore.dev>
In-Reply-To: <177911@nixpkgs.nixlore.dev>
References: <177911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177911#issuecomment-1174337352
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for information: I stumbled over a bug in VirtualBox with different symptoms (https://github.com/NixOS/nixpkgs/issues/179210) which led me to the following upstream bug report as the cause of my trouble: https://www.virtualbox.org/ticket/20914 . That report's title formerly read "Windows 10 VM crashes with Linux 5.18 kernel" and describes similar problems as those described here.  So I have the suspicion that those bugs have the same cause and might also be fixed by the same patch.

I have prepared a pull request for master here https://github.com/NixOS/nixpkgs/pull/180165 which hopefully fixes "my" bug.  Maybe you can test if it fixes the issue at hand as well.  For NixOS 22.05, there is an update of VirtualBox to version 6.1.34 pending https://github.com/NixOS/nixpkgs/pull/177413, which needs to be applied prior to the patch in https://github.com/NixOS/nixpkgs/pull/180165 .

But beware: On my machine, this bug causes data corruption on the VM's hard disks (after updating a guest Linux inside a VirtualBox with a buggy VirtualBox version, the guest malfunctioned even after installing a fixed VirtualBox version on the host).  If the guest OS still behaves erroneously after compiling/installing a presumably fixed version of VirtualBox, it might also be due to data corruption that has happened earlier, when a buggy version of VirtualBox was used.  So testing should be probably be done with an older snapshot or a fresh OS installation in the guest.
