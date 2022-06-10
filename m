From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: add kexec-tarball
Date: Fri, 10 Jun 2022 08:37:19 +0000
Message-ID: <176004.c1152119836@nixpkgs.nixlore.dev>
In-Reply-To: <176004@nixpkgs.nixlore.dev>
References: <176004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176004#issuecomment-1152119836
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have not seen any incompatibilities issues with delivering an own kexec in various Linux distributions I tested this kexec tarball before. Can you elaborate on that?

Alpine Linux' kernel doesn't ship kexec functionality. Some distros might set `LD_LIBRARY_PATH` or other variables, that might leak in incompatible linkers.

> You need root permission to do kexec anyway, so writing permissions can be expected. […] Extracting to / is fine if you don't intend to keep the original OS

In some cases you still can't. NixOS mounts /nix/store read-only, even for root, and some other "immutable" distros (FCOS maybe?) also may disallow creating new folders in `/`.


TL;DR; there's plenty of reasons why the `kexec tarball` doesn't work, and I don't too much of a reason why we can't tell people to install `kexec-tools` via their distro, and then use the script.
