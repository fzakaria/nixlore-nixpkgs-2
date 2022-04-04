From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 18:20:06 +0000
Message-ID: <167016.c1087870086@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1087870086
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh Do you think it'd be possible to pull these JSON manifests with `fetchurl`?

No, that would mean we would import from a derivation (IFD), where a derivation is the result of a build step (that is, the fetching). We can't use `fetchTarball` or so in Nixpkgs either (which does work during eval).
