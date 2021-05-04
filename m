From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME module hitting account rate limits due to simultaneous cert creation
Date: Tue, 04 May 2021 18:56:42 +0000
Message-ID: <101981.c832169570@nixpkgs.nixlore.dev>
In-Reply-To: <101981@nixpkgs.nixlore.dev>
References: <101981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101981#issuecomment-832169570
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! This is now a solved issue :) I implemented a system of [account targets](https://github.com/NixOS/nixpkgs/blob/4e55c8bc6703699a016093e9bf745bd713bcdfba/nixos/modules/security/acme.nix#L744) (`acme-account-${hash}.target`) a while back to prevent multiple simultaneous account registrations and [a test](https://github.com/NixOS/nixpkgs/blob/4e55c8bc6703699a016093e9bf745bd713bcdfba/nixos/tests/acme.nix#L365) to cover it. It also stops registration spam to Let's Encrypt if for some reason registration fails on the "leader" certificate. You can still hit rate limits if you have > 5 unique email addresses configured, but that is a configuration problem that the user can solve. I'm going to close this issue now but if you see it happening again let me know.
