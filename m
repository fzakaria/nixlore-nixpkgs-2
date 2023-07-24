From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tpm2-pytss: fixup build
Date: Mon, 24 Jul 2023 05:25:52 +0000
Message-ID: <245139.c1647230448@nixpkgs.nixlore.dev>
In-Reply-To: <245139@nixpkgs.nixlore.dev>
References: <245139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245139#issuecomment-1647230448
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That also works, but I don't know if that's worth it.
This only patches the preprocessor call used to "auto detect" the types pytss wants to bind to. I'm afraid that `hardeningDisable` will also disable fortify of the newly built objects (there is an `_libtpm2_pytss.abi3.so` used for ffi).
