From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11-beta: mark broken for linux 5.19
Date: Sat, 13 Aug 2022 11:14:12 +0000
Message-ID: <186321.c1214140110@nixpkgs.nixlore.dev>
In-Reply-To: <186321@nixpkgs.nixlore.dev>
References: <186321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186321#issuecomment-1214140110
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the comments in https://github.com/aaronp24/nvidia-versions/blob/main/nvidia-versions.txt there are 3 `maturity` levels on the current development branch.

`long-lived-branch-release` is the 'production' branch, it never gets superceded.
`official` is the 'stable' branch, it gets superceded by `long-lived-branch-release` if that branch has a newer version.
`beta` is the 'beta' branch, it gets superceded by `official` if that branch has a newer version.

In addition this superceding happens across major releases, not just minor versions. This can be seen by the fact that the 'official' branch is still stuck on `495.46` but isn't getting linux kernel compatibility patches, while the `long-lived-branch-release` branch is.

As a side-note it appears the `legacy_340` is no longer officially supported by NVIDIA: https://github.com/aaronp24/nvidia-versions/blob/main/NVVersionParser.hs#L22
