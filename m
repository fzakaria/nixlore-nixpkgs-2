From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Sat, 16 Dec 2023 14:40:21 +0000
Message-ID: <239201.rc1428827038@nixpkgs.nixlore.dev>
In-Reply-To: <239201.patch.6008246790d4@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev> <239201.patch.6008246790d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#discussion_r1428827038
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-timesyncd-nscd-dnssec.nix b/nixos/tests/systemd-timesyncd-nscd-dnssec.nix
> @@ -0,0 +1,40 @@
> [...]
> +      networking.nameservers = [ eth1IP ];
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("tinydns.service")
> +    machine.wait_for_unit("systemd-timesyncd.service")
> +    machine.wait_until_succeeds("journalctl -u systemd-timesyncd.service --grep='Resolved address 127.0.0.1:123 for fake.ntp'", timeout=60)
> +  '';

Please add a `machine.fail` nslookup command, to ensure other services still fail because of broken dnssec.
