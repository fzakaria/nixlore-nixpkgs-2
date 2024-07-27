From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 27 Jul 2024 03:33:27 +0000
Message-ID: <234651.c2253731126@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2253731126
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`extendMkDerivation` and `adaptMkDerivation` now take an extra argument set to configure their behaviors. One can leave them empty (`adaptMkDerivation { } stdenv.mkDerivation (finalAttrs: args: { ... })`) for the default behavior. This change allows customization like `adaptMkDerivation { modify = drv: ...; } stdenv.mkDerivation (finalAttrs: args: { ... })` without adding another variant like `adaptMkDerivationModified`.

I also adopted the relevant format for writing comment block documentation for `lib.extendMkDerivation` and `lib.adaptMkDerivation` and formatted all the examples inside `fixed-point-arguments.chapter.md` with `nixfmt`.
