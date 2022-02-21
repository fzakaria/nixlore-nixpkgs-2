From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modprobe options in stage-1
Date: Mon, 21 Feb 2022 14:43:25 +0000
Message-ID: <157839.c1046951695@nixpkgs.nixlore.dev>
In-Reply-To: <157839@nixpkgs.nixlore.dev>
References: <157839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157839#issuecomment-1046951695
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s not a keyboard issue for me. I can enter my password normally, it succeeds opening the encrypted disks but then it fails to continue booting.
(Pressing `*` to ignore the error then fails with `/mnt-root/some/path/in/nix/store` not found)

My experiments point to the changes in `nixos/modules/system/boot/stage-1.nix` causing this issue.

Looking in there, there’s
```
blacklist nouveau
# More blacklists
blacklist f2fs # My root is formatted with f2fs, so this is bad
# More blacklists

# For some reason this is in there twice with the same path
options firmware_class path=/nix/store/…/lib/firmware

options firmware_class path=/nix/store/…/lib/firmware
```
