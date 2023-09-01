From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add option to configure systemd service
Date: Fri, 01 Sep 2023 01:12:21 +0000
Message-ID: <252656.c1701974773@nixpkgs.nixlore.dev>
In-Reply-To: <252656@nixpkgs.nixlore.dev>
References: <252656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252656#issuecomment-1701974773
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MinerSebas I took inspiration from the syncoid module which _does_ expose the systemd service (it has both a [global](https://github.com/NixOS/nixpkgs/blob/5f287352830578a8ec7ef154afb1a3be2a3a8937/nixos/modules/services/backup/syncoid.nix#L175-L181) and [per job](https://github.com/NixOS/nixpkgs/blob/5f287352830578a8ec7ef154afb1a3be2a3a8937/nixos/modules/services/backup/syncoid.nix#L269-L275) which is slightly more complicated)

Yes you definitely can directly use `systemd.services.borgbackup-job-foo` but you a) have to peek at the module and utilize the exact same job naming scheme, and b) have to hope that the module doesn't change what is included in the name
