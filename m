From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: add kexec-tarball
Date: Mon, 05 Sep 2022 09:45:41 +0000
Message-ID: <176004.c1236777596@nixpkgs.nixlore.dev>
In-Reply-To: <176004@nixpkgs.nixlore.dev>
References: <176004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176004#issuecomment-1236777596
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think NixOS should at least merge the extra functionality into its kexec feature, like copying the ssh keys.

> kexec-boot.nix relies on the fact that kexec is installed on the host

> This assumes that location is something the user is able to write to.

> Some distros might set LD_LIBRARY_PATH or other variables, that might leak in incompatible linkers.

All solvable by including a static build of `kexec-tools` and perhaps `cpio`. These static builds could be added to the end of PATH and a boolean NixOS option could make the inclusion of tools configurable to save some bytes when you know that the old distro provides them.
