From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.twisted: 20.3.0 -> 21.7.0
Date: Sat, 07 Aug 2021 11:19:02 +0000
Message-ID: <132900.c894641450@nixpkgs.nixlore.dev>
In-Reply-To: <132900@nixpkgs.nixlore.dev>
References: <132900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132900#issuecomment-894641450
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`txtorcon` has reverse dependencies, such as `magic-wormhole` which seems to get quite a lot of use.

An alternative is to apply https://github.com/meejah/txtorcon/pull/351 (that would be https://github.com/meejah/txtorcon/commit/94ca067373e10bd1af3a27b9f4a5cf0dc958d803) to `txtorcon` until they come up with a release. Note how that _looks_ like a big patch until you notice most of it is stuff to do with their own CI and we could probably use `fetchpatch` to filter it down to just the `test/test_util.py` and `txtorcon/torinfo.py` changes.
