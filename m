From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.OrderedBits: set platforms=x86
Date: Tue, 22 Nov 2022 17:22:38 +0000
Message-ID: <202240.c1324012713@nixpkgs.nixlore.dev>
In-Reply-To: <202240@nixpkgs.nixlore.dev>
References: <202240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202240#issuecomment-1324012713
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out! The `hackage-packages.nix`  file is generated automatically, so your change would be rolled back as is.

Luckily we have recently added a way to set custom `platforms`  attributes for indivdual packages recently. I have implemented the change you suggested properly in 58b8532158c7e4757a01b5dddb498bb0b1cb4c96. That commit will reach the master branch, but miss 21.11.

If you want to have it in 21.11 for ZHF, you need to do the following:

1. Retarget this PR to `release-21.11`.
2. Apply the change to `main.yaml`  as done in my commit.
3. Run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh` from the repository root to apply the changes to the generated files.
