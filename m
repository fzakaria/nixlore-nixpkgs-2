From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update haskellPackages
Date: Sun, 09 May 2021 14:10:15 +0000
Message-ID: <122286.c835815158@nixpkgs.nixlore.dev>
In-Reply-To: <122286@nixpkgs.nixlore.dev>
References: <122286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122286#issuecomment-835815158
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not a huge problem either way. In the worst case I just mark them manually broken.
> But I am not sure what the most principled way forward is. It strikes me as a bit weird anyways that we don‘t have jobs with unknown license but then we take no issue in building them for reverse dependencies?

To be honest the correct way forward is to patch cabal2nix to emit `lib.licenses.unfree` instead of `unknown`. Unknown literally means that and as well that we can't know if we'll run into legal issues if we build such packages on hydra and redistribute them in binary form.
