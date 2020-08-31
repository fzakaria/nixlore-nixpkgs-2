From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Mon, 31 Aug 2020 14:13:50 +0000
Message-ID: <95536.c683805002@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-683805002
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is a good idea.

* It's yet another undiscoverable "magic" mechanism like `.override` and `.overrideDerivation`.

* It's yet another derivation attribute that prevents all derivation inputs from being garbage-collected. It doesn't make the GC situation worse in itself but it's another GC-preventing feature that we can never get rid of.
