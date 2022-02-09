From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modprobe: add boot.initrd.extraModprobeConfig option
Date: Wed, 09 Feb 2022 15:48:58 +0000
Message-ID: <145013.c1033906060@nixpkgs.nixlore.dev>
In-Reply-To: <145013@nixpkgs.nixlore.dev>
References: <145013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145013#issuecomment-1033906060
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry that I didn't find the two PRs.
If I read the proposed changes from the other two PRs correctly, the only thing missing from this PR compared to the others is the `boot.initrd.blacklistedKernelModules` option. Feel free to add it in a new PR if you see a use-case for it.
I don't think adding everything from `boot.blacklistedKernelModules` to `boot.initrd.blacklistedKernelModules` (and excluding the firmware files) is a good idea. With the changes in this PR, adding something to `boot.initrd.blacklistedKernelModules` also takes effect after the initrd. If some modprobe.d config needs to be applied in the initrd and also during normal operation, just add it to `boot.initrd.blacklistedKernelModules`.
