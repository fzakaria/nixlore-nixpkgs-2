From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] stdenv: add pure Linux stdenv support for powerpc64le and sparc64
Date: Wed, 13 Oct 2021 03:55:56 +0000
Message-ID: <141448.c941894052@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448#issuecomment-941894052
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, I'm glad there are others interested in exotic platforms. Feel free to ping me for review on any related PRs.

W.r.t. bootstrap tools, see also https://github.com/NixOS/nixpkgs/pull/115406. These always get held up because it's hard to verify that the bootstrap tools are reproducible - how do you do that for native bootstrap tools on a platform we don't support yet? But on the other hand, cross-compiled bootstrap tools won't build stdenv because of https://github.com/NixOS/nixpkgs/issues/113977, so I'm not really sure how to proceed here.

Your first commit (https://github.com/NixOS/nixpkgs/commit/b8eebed2d146fdd53cc266766c0d11b0490770ff) looks pretty noncontroversial, if you'd like to split that off into a separate PR we could probably get that merged quickly and start playing around with cross-compiled sparc64 packages.
