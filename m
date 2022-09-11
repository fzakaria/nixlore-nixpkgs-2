From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd journal remote and related
Date: Sun, 11 Sep 2022 13:21:21 +0000
Message-ID: <189277.rc967828070@nixpkgs.nixlore.dev>
In-Reply-To: <189277.rc960743677@nixpkgs.nixlore.dev>
References: <189277@nixpkgs.nixlore.dev> <189277.rc960743677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189277#discussion_r967828070
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/systemd-journal-remote/ca.cert.pem b/nixos/tests/common/systemd-journal-remote/ca.cert.pem
> @@ -0,0 +1,20 @@
> +-----BEGIN CERTIFICATE-----

I think the expiry date on these is waaay in the future. Iirc the main reason to commit these to git is that you want to be able to add the same set of trusted CA certs to each test VM on creation. However, I'm in full agreement that we should avoid this. We can probably make it so that the CA certs can be generated + distributed at build time. I'll look into this for the acme tests and report back
