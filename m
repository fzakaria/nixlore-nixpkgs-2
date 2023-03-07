From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname --fqdn broken when enableIPv6 = false
Date: Tue, 07 Mar 2023 12:26:26 +0000
Message-ID: <196934.c1458084157@nixpkgs.nixlore.dev>
In-Reply-To: <196934@nixpkgs.nixlore.dev>
References: <196934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196934#issuecomment-1458084157
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this doesn't make too much sense - I'd assume `nsncd` and `nscd` should behave the same when it comes to that. They're simply calling out to the same NSS modules to do the work.

We do have `nixos/tests/hostname.nix` which tests that `hostname --fqdn` works. It currently seems to be failing in the `hostname --fqdn` testcase, when run with nsncd, and succeeds when setting `services.nscd.enableNsncd` to `false`. - cc @NinjaTrappeur 

Let's figure out this regression first, and not draw too early conclusions about this being a "IPv6 is disabled issue".
