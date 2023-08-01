From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: allow disabling of tests
Date: Tue, 01 Aug 2023 07:32:57 +0000
Message-ID: <246408.c1659732975@nixpkgs.nixlore.dev>
In-Reply-To: <246408@nixpkgs.nixlore.dev>
References: <246408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246408#issuecomment-1659732975
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it's weird that such an override would not change the configure flags.  I'd either
- expose it as an explicit parameter (`tpm2-tss.override { someParameter }`), perhaps even keeping it named `doCheck` (and default value as before)
- or use `stdenv.mkDerivation (finalAttrs: { ... finalAttrs.doCheck instead of runTests ... })`

EDIT: the second option might be better, even if slightly more complicated.
