From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd journal remote and related
Date: Sun, 11 Sep 2022 18:07:26 +0000
Message-ID: <189277.rc967866474@nixpkgs.nixlore.dev>
In-Reply-To: <189277.rc960743677@nixpkgs.nixlore.dev>
References: <189277@nixpkgs.nixlore.dev> <189277.rc960743677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189277#discussion_r967866474
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/systemd-journal-remote/ca.cert.pem b/nixos/tests/common/systemd-journal-remote/ca.cert.pem
> @@ -0,0 +1,20 @@
> +-----BEGIN CERTIFICATE-----

Heh and I was quickly reminded why it was done this way: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r505410235 

So I'm indifferent about keeping or not keeping the certs in the store. On one hand, it avoids the issue described in that linked comment chain, on the other it's very unlikely that the tests would run across hosts in such a way that two different sources of that derivation may be used in a single execution? The test suite and VM images are all built at once, so despite the possibility of the derivation being impure surely it'll never cause an issue in practise?
