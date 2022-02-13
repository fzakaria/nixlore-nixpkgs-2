From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Construct SSH options using arrays
Date: Sun, 13 Feb 2022 22:08:13 +0000
Message-ID: <148906.c1038451382@nixpkgs.nixlore.dev>
In-Reply-To: <148906@nixpkgs.nixlore.dev>
References: <148906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148906#issuecomment-1038451382
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think we need to preserve the ability for the user to set an initial `NIX_SSHOPTS`:

https://github.com/NixOS/nixpkgs/blob/8a64ba7e7e2efac95e24dcd7a2b0e995619b4613/nixos/doc/manual/man-nixos-rebuild.xml#L518-L519

We should rename our internal array `NIX_SSHOPTS` so it doesn’t conflict with the user’s string `NIX_SSHOPTS`. Non-exported shell variables should have lowercase names anyway.
