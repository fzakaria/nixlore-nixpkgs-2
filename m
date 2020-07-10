From: "jahkeup" <jahkeup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS fails to build with latest kernel
Date: Fri, 10 Jul 2020 22:21:50 +0000
Message-ID: <91509.c656919589@nixpkgs.nixlore.dev>
In-Reply-To: <91509@nixpkgs.nixlore.dev>
References: <91509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91509#issuecomment-656919589
X-GitHub-Login: jahkeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mistook the [update to use `zfs-0.8.4`](https://github.com/NixOS/nixpkgs/commit/1b3825ebcbe7a855097208f579d09525cea94f72) to be released in the `nixos-20.03` channel. I was able to pull in this change and build the kernel module successfully. 

To me, this suggests that the `0.8.4` patchset (ie: the [mentioned change](https://github.com/NixOS/nixpkgs/commit/1b3825ebcbe7a855097208f579d09525cea94f72)) should be backported to `nixos-20.03`, tested, and then released to its channels. Otherwise, we'll be unable to use `kernelPackages_latest` with `zfs`.
