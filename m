From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Sun, 16 Apr 2023 16:11:31 +0000
Message-ID: <215158.c1510422922@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#issuecomment-1510422922
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! 

> I think it would be easier to understand what is happening if we try to combine the files to a reasonable extend

I'm totally open to suggestions on how to combine or otherwise restructure this to make it easier to understand. Here's what I had thought made sense:
- there's a function to build a single VM (`build-vm.nix`)
- there's `vms.nix` with a bunch data describing the different VMs and what specific settings they need. This data is derived from the `mvm` script for each VM.
- then `default.nix` ties is together by calling `build-vm.nix` on each supported VM and exposing that in an attrset.

This was my best shot, let me know if you prefer something else.

Also, since a few of your comments related to the version metadata (date, revision, hash), I also wanted to share the output of the version info to illustrate how that metadata gets used, in case that's helpful. Here's the output of `squeak -version` from the prebuilt VM:
```
5.0-202206021410  Thu Jun  2 15:27:35 UTC 2022 gcc 8 [Production Spur 64-bit aarch64 VM]
CoInterpreter VMMaker.oscog-dtl.3185 uuid: 0e7f07b8-eed6-4362-b223-86c98594ddb9 Jun  2 2022
StackToRegisterMappingCogit VMMaker.oscog-mt.3179 uuid: c6fbcb07-2a19-ed4f-8b40-9c119a70882a Jun  2 2022
VM: 202206021410 root@e70d3163df94:/home/runner/work/opensmalltalk-vm/opensmalltalk-vm
Date: Thu Jun 2 16:10:44 2022 CommitHash: c9fd365
Plugins: 202206021410 root@e70d3163df94:/home/runner/work/opensmalltalk-vm/opensmalltalk-vm
Linux e70d3163df94 5.13.0-1025-azure #29~20.04.1-Ubuntu SMP Thu May 19 14:50:45 UTC 2022 aarch64 GNU/Linux
plugin path: /tmp/Squeak6.0-22104-64bit-202206021410-Linux-ARMv8/bin/ [default: /tmp/Squeak6.0-22104-64bit-202206021410-Linux-ARMv8/bin/]
```
And here's the output from the Nix built VM
```
5.0-202206021410  Sun Apr 16 15:55:25 UTC 2023 gcc 9.5.0 [Production Spur 64-bit aarch64 VM]
CoInterpreter VMMaker.oscog-dtl.3185 uuid: 0e7f07b8-eed6-4362-b223-86c98594ddb9 Jan  1 1980
StackToRegisterMappingCogit VMMaker.oscog-mt.3179 uuid: c6fbcb07-2a19-ed4f-8b40-9c119a70882a Jan  1 1980
VM: 202206021410 https://github.com/OpenSmalltalk/opensmalltalk-vm/archive/202206021410.tar.gz
Date: Thu Jun 2 14:10:00 2022 CommitHash: c9fd36530d2c
Plugins: 202206021410 https://github.com/OpenSmalltalk/opensmalltalk-vm/archive/202206021410.tar.gz
Linux localhost 6.1.20 #1-NixOS SMP Fri Mar 17 07:50:33 UTC 2023 aarch64 GNU/Linux
plugin path: /nix/store/f671idc7hvkh1i7ba6cqhc8vwwb678dr-opensmalltalk-vm-linux64ARMv8-squeak-cog-spur-202206021410/lib/squeak/5.0-202206021410-64bit/ [default: /nix/store/f671idc7hvkh1i7ba6cqhc8vwwb678dr-opensmalltalk-vm-linux64ARMv8-squeak-cog-spur-202206021410/lib/squeak/5.0-202206021410-64bit/]
```
