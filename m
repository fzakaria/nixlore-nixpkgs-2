From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkd.privacy test broken by systemd 247 upgrade
Date: Mon, 14 Dec 2020 22:48:22 +0000
Message-ID: <106858.c744760140@nixpkgs.nixlore.dev>
In-Reply-To: <106858@nixpkgs.nixlore.dev>
References: <106858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106858#issuecomment-744760140
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly the test its running is the only one with a '!' negation. Removing the negation causes the test to not hang, however I think that also changes the semantics of the test.

I wrote the privacy test so let me clarify: this subtest is checking whether the default address for outbound connections is temporary ([RFC 4941](https://tools.ietf.org/html/rfc4941)) on the client `with tempAddress = "default"`. It does so by looking for a permanent EUI-64 address (based on the interface MAC address) and negating the result of `grep`.

On the other client, `tempAddress = "enabled"` instead, so temporary addresses are assigned but not used by default.

Since the [scripted](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.networking.scripted.privacy.x86_64-linux) test is passing, it looks like networkd made a breaking change or introduced a bug regarding temporary addresses. A breaking change in `ip-route` or the kernel would have affected both tests.
