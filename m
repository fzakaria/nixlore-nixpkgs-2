From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: accept SRI in hex and base32
Date: Sat, 16 Sep 2023 20:46:07 +0000
Message-ID: <199660.c1722313011@nixpkgs.nixlore.dev>
In-Reply-To: <199660@nixpkgs.nixlore.dev>
References: <199660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199660#issuecomment-1722313011
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tooling argument: as the original value is base16 typically, you either need to complicate the tools that generate nix expressions (conversion to base64; including humans copy&pasting so far) or those that consume the nix expressions (accept more than base64).  I don't see why the first would be clearly superior.

I thought it's better to have an *option* to keep the same format as what is published elsewhere (typically).  That option has always been here through attributes like `sha256`; this PR allows to exercise it additionally with the `hash` attribute by trivial textual transformation, as I understand that uniformity in attribute names can be useful (we had issues with overriding).

Of course it's about opinions, to some extent 🤷🏽
