From: "nesteroff" <nesteroff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Wed, 20 Dec 2023 16:29:03 +0000
Message-ID: <239201.rc1432934043@nixpkgs.nixlore.dev>
In-Reply-To: <239201.rc1428825470@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev> <239201.rc1428825470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#discussion_r1432934043
X-GitHub-Login: nesteroff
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

Yep, `.test` is indeed a special case in systemd: https://github.com/systemd/systemd/blob/main/src/resolve/resolved-dns-trust-anchor.c#L112C22-L112C22. According to the documentation, negative trust anchors define domains where DNSSEC validation shall be turned off.
