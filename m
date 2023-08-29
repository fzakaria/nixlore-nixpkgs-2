From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: fix srcStatic hash
Date: Tue, 29 Aug 2023 10:12:54 +0000
Message-ID: <251479.c1697153231@nixpkgs.nixlore.dev>
In-Reply-To: <251479@nixpkgs.nixlore.dev>
References: <251479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251479#issuecomment-1697153231
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, had a similar thought when I've first seen this, but forgot about it.

First of all, to give everyone a chance to verify, here's the old tarball from my store: https://wolke.mbosch.me/s/YR65bdtY6d4MeSe (out path is `/nix/store/mysg53a5zfbh4wg4s025f7klw65q7va7-grafana-10.1.0.linux-amd64.tar.gz`, this is what I get when running `nix-build -A grafana.srcStatic` on bff4a3526bd871d868a487a008ae47eec8869b3f).

A `diffoscope` with everything in the unpacked tarball is still running (because diffing `bin`/ is very slow), but this one is uninteresting for us anyways because we don't use that, but our own binaries.
A second run with `bin` excluded gives mostly modify date differences and the following: https://gist.github.com/Ma27/c30062629db54a3f1c0dc3c41eea1f32

Not sure why they'd republish, but this seems like an impurity on building the release tarball to me.
