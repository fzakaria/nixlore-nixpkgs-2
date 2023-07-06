From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fetch submodules in parallel
Date: Thu, 06 Jul 2023 07:40:19 +0000
Message-ID: <238733.c1623147834@nixpkgs.nixlore.dev>
In-Reply-To: <238733@nixpkgs.nixlore.dev>
References: <238733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238733#issuecomment-1623147834
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This did actually break at least some FODs (I really need to finish making my FOD reproducibility checker...)

I'm still investigating to see why, but specifically it broke the FOD hashes for the `importCargoLock` git deps in `gst_all_1.gst-plugins-rs`. It seems before this commit it checked out the submodules in the `fetchgit` that `importCargoLock` used, but after this commit it no longer checks out the submodules

Edit: I got the sides of the diff I was looking at reversed. I edited the above to fix it
