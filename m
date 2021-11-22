From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installer: increase the VM memory
Date: Mon, 22 Nov 2021 13:07:44 +0000
Message-ID: <146810.c975504459@nixpkgs.nixlore.dev>
In-Reply-To: <146810@nixpkgs.nixlore.dev>
References: <146810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146810#issuecomment-975504459
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Later I found #146928, but that one did *not* solve the problem for me.  Maybe it's not showing OOM anymore but it still hangs.  And it's rather weird, given that it apparently worked OK until recently with way less RAM and increasing RAM broke it.

The hang I'm repeatedly getting locally:
```
vm-test-run-installer-luksroot-format1> machine # copying channel...
vm-test-run-installer-luksroot-format1> machine # [  946.595906] systemd[1]: Starting Cleanup of Temporary Directories...
vm-test-run-installer-luksroot-format1> machine # [  947.720617] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
vm-test-run-installer-luksroot-format1> machine # [  947.746161] systemd[1]: Finished Cleanup of Temporary Directories.
```
