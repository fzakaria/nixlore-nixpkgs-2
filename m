From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: fix CVE-2023-29383
Date: Fri, 26 May 2023 04:35:58 +0000
Message-ID: <233924.c1563797817@nixpkgs.nixlore.dev>
In-Reply-To: <233924@nixpkgs.nixlore.dev>
References: <233924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233924#issuecomment-1563797817
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs analysis as to why `OfBorg / shadow, shadow.passthru.tests on aarch64-linux` fails with the changes from this PR:

```
       > shadow # [   33.497294] groupadd[1147]: failed to add group foobar to /etc/group
       > shadow # [   33.498594] groupadd[1147]: failed to add group foobar
       > shadow: output:
       > Test "Groups" failed with error: "command `groupadd foobar` failed (exit code 10)"
       > cleanup
       > kill machine (pid 8)
       > shadow # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/0h3w0lbf4s4ax82s4h5yk31g1qhjsx7z-python3-3.10.11/bin/python3.10)
       > (finished: cleanup, in 0.04 seconds)
       > kill vlan (pid 7)
       For full logs, run 'nix log /nix/store/nrqdlqasfmnpkr3rcxdks2srcqqfcv4x-vm-test-run-shadow.drv'.
```
