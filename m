From: "matthewmazzanti" <matthewmazzanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkd.privacy test broken by systemd 247 upgrade
Date: Mon, 14 Dec 2020 18:23:23 +0000
Message-ID: <106858.c744623531@nixpkgs.nixlore.dev>
In-Reply-To: <106858@nixpkgs.nixlore.dev>
References: <106858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106858#issuecomment-744623531
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the test is failing on this section:
https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/networking.nix#L591

Interestingly the test its running is the only one with a '!' negation. Removing the negation causes the test to not hang, however I think that also changes the semantics of the test.
