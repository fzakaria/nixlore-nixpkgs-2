From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Sat, 16 Dec 2023 14:33:53 +0000
Message-ID: <239201.rc1428825470@nixpkgs.nixlore.dev>
In-Reply-To: <239201.patch.6008246790d4@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev> <239201.patch.6008246790d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#discussion_r1428825470
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-timesyncd-nscd-dnssec.nix b/nixos/tests/systemd-timesyncd-nscd-dnssec.nix
> @@ -0,0 +1,40 @@
> [...]
> +      services.resolved.dnssec = "true";
> +
> +      services.tinydns = {
> +        enable = true;
> +        ip = eth1IP;
> +        data = ''
> +          .ntp:${eth1IP}
> +          +.fake.ntp:127.0.0.1:300

This being 127.0.0.1 confused me a bit, it might trick people into thinking there's actually a NTP server listening.

Can you pick one of the "more public, and known to be unreachable inside a VM test" documentation IPs from https://datatracker.ietf.org/doc/rfc5737/ ?

Also, the :300 at the end is confusing, could be mistaken as a port number (?) for people not familiar with TinyDNS. According to the examples in https://wiki.alpinelinux.org/wiki/TinyDNS_Format, It should be possible to drop the TTL, field.
