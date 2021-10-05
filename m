From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thoughts on how to improve Linux kernel maintenance a bit
Date: Tue, 05 Oct 2021 07:02:47 +0000
Message-ID: <140281.c934124770@nixpkgs.nixlore.dev>
In-Reply-To: <140281@nixpkgs.nixlore.dev>
References: <140281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140281#issuecomment-934124770
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To chime in, I support decoupling hardened kernel bumps from vanilla kernel bumps. Adopting the the hardening patches takes time and testing, so hardened kernels will often be delayed by a few days.
For minor version bumps the upgrade script should attempt to apply the patchset from the previous version, if no matching patchset is available. If it applies cleanly and compiles, fine. If not: simply delay the Kernel update.

Another thing that we should take care of before 21.11 are the other Kernel flavours, e.g. Xanmod. While the version in unstable is pretty up-to-date, 21.05 is currently stuck with 5.12.13-xanmod.
Maybe the update-script can be extended to ensure that backports are taken care of and we should provide `linuxPackages_xanmod_latest` and `linuxPackages_xanmod_lts`.
ping @fortuneteller2k @lovesegfault for their view on this
