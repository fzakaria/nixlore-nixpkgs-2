From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: preload jemalloc
Date: Sat, 29 May 2021 13:09:38 +0000
Message-ID: <124566.c850831183@nixpkgs.nixlore.dev>
In-Reply-To: <124566@nixpkgs.nixlore.dev>
References: <124566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124566#issuecomment-850831183
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be a risk only if there's a heap security vulnerability in Python itself that would be exploitable from synapse, which sounds quite unlikely; or in a C Python extension used by synapse — I don't have numbers here, but would guess it to be quite unlikely too.

This being said, we should probably check that we see non-negligible benefits in at least one “normal-sized” deployment before merging (as opposed to matrix.org-sized deployment), because even though slim it's still a (slight) additional risk (by making exploitation of other vulnerabilities easier).
