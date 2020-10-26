From: "utsl42" <utsl42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils: fix an error handling bug in the Gold linker
Date: Mon, 26 Oct 2020 14:35:21 +0000
Message-ID: <101666.c716587845@nixpkgs.nixlore.dev>
In-Reply-To: <101666@nixpkgs.nixlore.dev>
References: <101666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101666#issuecomment-716587845
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may also be reasonable to simply go through and disable gold on musl. It's alleged that it's poorly maintained upstream, with Google's interest shifted to lld, and there do seem to be other issues with it. In combination with https://github.com/NixOS/nixpkgs/pull/101606, this fixes building multiple versions of llvm, but I was also able to fix their builds by disabling the gold plugin. This approach would not require the same mass rebuilding that fixing this bug in binutils does.

Testing this, I found that ld.gold and ld.bfd differ in handling -static-pie. ld.gold appears to take -static to override -pie, while ld.bfd does not, requiring -static-pie. ld.gold throws an error for -static-pie, so the combination of these two changes could create a problem for pkgsStatic.
