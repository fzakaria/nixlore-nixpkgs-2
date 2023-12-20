From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Wed, 20 Dec 2023 11:55:46 +0000
Message-ID: <239201.rc1432623625@nixpkgs.nixlore.dev>
In-Reply-To: <239201.rc1428825470@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev> <239201.rc1428825470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#discussion_r1432623625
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

Maybe there's some special-casing for `.test` somewhere, but I don't think it matters much in this internet-isolated VM test.
