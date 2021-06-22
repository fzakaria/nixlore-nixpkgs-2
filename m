From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python environments miss packages on WSL
Date: Tue, 22 Jun 2021 10:34:30 +0000
Message-ID: <127644.c865868316@nixpkgs.nixlore.dev>
In-Reply-To: <127644@nixpkgs.nixlore.dev>
References: <127644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127644#issuecomment-865868316
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm… for practical reasons I decided to switch to [NixOS WSL](https://github.com/Trundle/NixOS-WSL) directly instead of my previous Ubuntu WSL + Nix setup. I can't reproduce the issue in there either.

I checked my `.profile` and it has the Nix environment scripts.

Interestingly, a simple `nix store repair ...` on the faulty python-3.8.9-env store path fixed my simple reproduction reported here. However, for my real more complex use case this had no effect. Also just by adding another package (I tried scipy), it broke again. I feel like something's still fishy here, but perhaps this is more of a Nix issue than a nixpkgs issue?
