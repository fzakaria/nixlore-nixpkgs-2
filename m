From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: If a certificate is provisioned with DNS-01 rather than HTTP-01 challenge, nginx still creates the HTTP-01 challenge endpoint
Date: Fri, 04 Aug 2023 13:14:27 +0000
Message-ID: <235128.c1665591331@nixpkgs.nixlore.dev>
In-Reply-To: <235128@nixpkgs.nixlore.dev>
References: <235128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235128#issuecomment-1665591331
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there - just to provide an update, this is effectively a clone of #210807 . The solution is to set the `acmeRoot` for your virtual host(s) to `null`, which will force disabling of the acme-challenge directory.

We may be able to add conditional logic for this in the future. Haven't quite worked out a non-breaking scenario yet but the conditional you quoted could potentially be extended to add a check for DNS-01.
