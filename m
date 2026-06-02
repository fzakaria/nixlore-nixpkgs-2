From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPv6 temporary addresses erroneously disabled in NixOS containers
Date: Tue, 02 Jun 2026 06:22:13 +0000
Message-ID: <250655.c4599304661@nixpkgs.nixlore.dev>
In-Reply-To: <250655@nixpkgs.nixlore.dev>
References: <250655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250655#issuecomment-4599304661
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the same fix should be applied to each `extraVeths` interface defined that way as well.

Note: `net.ipv6.conf.default.use_tempaddr` only applies to interfaces that are created *after* the sysctl is set, so in practice it never really works because it's already too late. To work around this there are udev rules that apply the sysctl when an interface appears, but I don't know if they work for a container, apparently they don't.
