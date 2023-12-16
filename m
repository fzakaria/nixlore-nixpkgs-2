From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Sat, 16 Dec 2023 14:30:59 +0000
Message-ID: <239201.rc1428824590@nixpkgs.nixlore.dev>
In-Reply-To: <239201.patch.6008246790d4@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev> <239201.patch.6008246790d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#discussion_r1428824590
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-timesyncd-nscd-dnssec.nix b/nixos/tests/systemd-timesyncd-nscd-dnssec.nix
> @@ -0,0 +1,40 @@
> +import ./make-test-python.nix ({ pkgs, ... }:

Can you add a comment paragraph on top of all this, explaining what the test does set up:
 - sets up a DNS server (tinydns) listening on the eth1 ip addess, serving .ntp and `fake.ntp` records
 - configures that DNS server as a resolver and enables dnssec
 - configures systemd-timesyncd to to use this fake.ntp hostname as a NTP server
 - peeks at the logs for systemd-timesyncd, ensuring the DNS lookup works
 
We should probably also explicitly point out we don't expect NTP to work, but only want to see that DNS lookup to succeed for timesyncd, even though dnssec is enabled.
