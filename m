From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg path of pinentry listed by nixos is not installed ...
Date: Sun, 22 Nov 2020 11:14:00 +0000
Message-ID: <97861.c731731582@nixpkgs.nixlore.dev>
In-Reply-To: <97861@nixpkgs.nixlore.dev>
References: <97861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97861#issuecomment-731731582
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnupg` really doesn't like picking up `pinentry` from `$PATH`. See my comment from https://github.com/NixOS/nixpkgs/pull/90214#issuecomment-652487240.

So running `nix-env -iA` to "install" various pinentrys to your environment won't help, even if https://github.com/NixOS/nixpkgs/issues/65325 would be fixed.

We currently do start a gpg-agent in a user session, which is configured with an appropriate pinentry depending on your system configuration: https://github.com/NixOS/nixpkgs/pull/71095

There were some ideas on having a wrapper at `${gnupg}/bin/pinentry` already some time ago (https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-549274360), which could pick up a pinentry from `$PATH`, but no-one has thought about the security implications, or stepped up to send a PR yet ;-)
