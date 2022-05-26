From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remove unfree HDCP blob from arm-trusted-firmware, closes #148890
Date: Thu, 26 May 2022 04:26:32 +0000
Message-ID: <158310.c1138140403@nixpkgs.nixlore.dev>
In-Reply-To: <158310@nixpkgs.nixlore.dev>
References: <158310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158310#issuecomment-1138140403
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not know if there's some magic property of this particular license that means it can't apply to binaries.

This [was discussed already](https://github.com/NixOS/nixpkgs/issues/148890#issuecomment-1031879737).

For software, the `license` field describes the license for the software's *source code*.  Otherwise the licenses' `unfree` field would be meaningless, and the `unfreeRedistributable` pseudo-license would be equivalent to `bsd` and therefore unnecessary.  This is not a feature of the particular license of this package, it is true uniformly across all licenses in `licenses.nix` (except the pseudo-licenses, which exist to indicate that the source code is unavailable).

Note that this is independent of, and orthogonal to, the question of whether or not the nixpkgs expression actually *uses said source code* to produce its outputs.  That question is resolved by [RFC 089](https://github.com/NixOS/rfcs/pull/89).

> Shouldn't this affect only RK3399 builds?

It only affects RK3399 builds.  No other platform uses that file.

Perhaps you were asking if the patch should be applied only when building for rk3399?  My understanding is that, in general, nixpkgs prefers that if a patch is to be applied and can be applied to all builds then it should be applied to all builds, so everything is building from the same source.

It is also very possible that Rockchip will release some future chip that has the same HDCP 2.0 decoder core, and some future release of `arm-trusted-firmware` will therefore need the patch for "RK9999 builds".  This way we won't get surprised if that happens.  They just released some "smart car AI" chip a year ago.

One possibility would be to set the default value of `unfreeIncludeHDCPBlob` to `false` on all platforms except rk3399, since doing so on those platforms would not produce any change in the resulting output.

Another possibility would be for `unfreeIncludeHDCPBlob` to default to `false` everywhere.  Unfortunately this would be a silent breaking change for any preexisting rk3399 users.
