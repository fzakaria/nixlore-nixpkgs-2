From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd journal remote and related
Date: Sat, 10 Sep 2022 12:30:25 +0000
Message-ID: <189277.rc967644869@nixpkgs.nixlore.dev>
In-Reply-To: <189277.rc960743677@nixpkgs.nixlore.dev>
References: <189277@nixpkgs.nixlore.dev> <189277.rc960743677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189277#discussion_r967644869
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/systemd-journal-remote/ca.cert.pem b/nixos/tests/common/systemd-journal-remote/ca.cert.pem
> @@ -0,0 +1,20 @@
> +-----BEGIN CERTIFICATE-----

@minijackson The certificates are now committed to the repo, and will still expire - and we'll suddenly have these VM tests fail once that day comes :-/

I think the certificates should be created at VM bootup, and then be distributed to the different machines.

Can you run change the machine configs to point to hard-coded paths outside the nix store, and actually do the cert generation through the test driver?

cc @m1cr0man, as this might be something to do in the ACME tests as well.
