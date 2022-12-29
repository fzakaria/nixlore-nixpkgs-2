From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Thu, 29 Dec 2022 16:50:41 +0000
Message-ID: <207135.c1367459558@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1367459558
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce your hashes. It looks like you built glibc against kernel 6.0 and I built it against kernel 6.1. I made the change which removes the aarch64-linux exception to the default GCC on top of nixpkgs commit `dac3b0d87329edf225ea7d2ed68b9ab79ca8c53b` then built the bootstrap files as described.

It's great that we've shown this is a viable path forward to fix the issue but it's definitely not mergeable as-is. We need reliable provenance for the bootstrap components.

I'm not sure of the protocol for that, looking through the history most times they have been built by Hydra as the "official" versions. But it would be awkward to break half of aarch64-linux for a week trying to get the bootstrap tools rebuilt, even on staging. Someone might be able to create a special branch and job though.
