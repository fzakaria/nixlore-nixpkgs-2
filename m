From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Fri, 03 Feb 2023 22:06:03 +0000
Message-ID: <207135.c1416463073@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1416463073
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should update the bootstrap tarball too. We have made great progress on the process updates but there's been some unexpected hitches and software is breaking faster than expected (Rust, Nix itself). It would be good to update, then pull the hacks for those back out. We can then fix the bootstrap with less of a time crunch and debris accumulation.

How exactly do you propose Hydra build the tarball? Can we have it build an arbitrary branch? The problem is if we merge the GCC 9->12 for `aarch64-linux` in order to cause a suitable bootstrap tarball to be built, significant amounts of software will break. It will be fixed again once the new bootstrap tarball is installed but I don't want `aarch64-linux` to be half-broken for a week while that happens.

I will continue trying to motivate and assist bootstrap improvements but I want to keep `aarch64-linux` healthy and cruft minimal as well.
