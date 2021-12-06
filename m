From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Mon, 06 Dec 2021 16:42:05 +0000
Message-ID: <148479.c986951202@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-986951202
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I first tried to build this with `nix-build -v -A vcv-rack` it failed because of hash mismatches. I was able to stop these mismatches by changing the sha256 sum for VCVRack/Fundamental to `1cnld5c682dfi6hkzs949zs05kranxgfivnzxszjd21ins10wz22` and the sha256 sum for VCVRack/Rack to `1xk7nrikrk7dnnk4ggjn1jis6qnywn52141mgixlcndml5na24la`. (Obtained these sums with `nix-prefetch-url --unpack "https://github.com/VCVRack/Rack/archive/v2.0.1.tar.gz"` etc.)

After that nix-build failed because the `prePatch` script line `cp dep/pffft/*.h dep/include` failed, because you removed the pffft source and other source dependencies from the derivation. I tried commenting out all these file copy operations that operate on sources that are no longer in the derivation, but the VCV Rack build still failed because it requires nanovg, and the derivation isn't supplying that in any way. How are you supplying these dependencies when you build VCV Rack 2 with this derivation?
