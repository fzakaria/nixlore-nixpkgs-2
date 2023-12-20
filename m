From: "nesteroff" <nesteroff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Wed, 20 Dec 2023 11:24:26 +0000
Message-ID: <239201.rc1432594845@nixpkgs.nixlore.dev>
In-Reply-To: <239201.rc1431948490@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev> <239201.rc1431948490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#discussion_r1432594845
X-GitHub-Login: nesteroff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-timesyncd-nscd-dnssec.nix b/nixos/tests/systemd-timesyncd-nscd-dnssec.nix
> @@ -0,0 +1,61 @@
> [...]
> +# the chicken-and-egg problem when DNSSEC validation needs the correct time to work, but to set the
> +# correct time, we need to connect to an NTP server, which usually requires resolving its hostname.
> +#
> +# This test does the following:
> +# - Sets up a DNS server (tinydns) listening on the eth1 ip addess, serving .ntp and fake.ntp records.
> +# - Configures that DNS server as a resolver and enables DNSSEC in systemd-resolved settings.
> +# - Configures systemd-timesyncd to use fake.ntp hostname as an NTP server.
> +# - Executes getent command to make sure DNS lookup fails due to broken DNSSEC.

Good catch. Fixed.
