From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Wed, 27 Sep 2023 13:44:55 +0000
Message-ID: <225904.c1737432590@nixpkgs.nixlore.dev>
In-Reply-To: <225904@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#issuecomment-1737432590
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK after observing the issues upstream more carefully, I took the liberty to take action on this. Here's what I did:

- Updated `xtensor`, while not allowing or supporting using xsimd, but only `xtl`, per https://github.com/xtensor-stack/xtensor/issues/2721 .
- Fixed the wierd workarounds regarding testing in `xtensor-python`, thanks to `toPythonModule` and `stdenv.mkDerivation`.

I also observed that https://github.com/xtensor-stack/xtensor/issues/2542 is not relevant.
