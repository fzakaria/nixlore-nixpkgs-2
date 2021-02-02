From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.0.1 -> 2.0.2
Date: Tue, 02 Feb 2021 13:13:40 +0000
Message-ID: <111648.c771625529@nixpkgs.nixlore.dev>
In-Reply-To: <111648@nixpkgs.nixlore.dev>
References: <111648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111648#issuecomment-771625529
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failures also occur on the current master.

However, I cannot build the tests locally.  It doesn't seem to be related to this PR because evaluation already fails with
```console
$ nix-build -A nixosTests.zfs.stable
error: --- TypeError --- nix-build
at: (513:23) in file: /home/henri/Code/nixpkgs/nixos/modules/tasks/filesystems/zfs.nix

   512|             environment.ZFS_FORCE = optionalString cfgZfs.forceImportAll "-f";
   513|             script = (importLib {
      |                       ^
   514|               # See comments at importLib definition.

'importLib' at /home/henri/Code/nixpkgs/nixos/modules/tasks/filesystems/zfs.nix:58:15 called without required argument 'awkCmd'
(use '--show-trace' to show detailed location information)
```
