From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to build devicetree overlays
Date: Sun, 17 Apr 2022 17:34:35 +0000
Message-ID: <169070.c1100920958@nixpkgs.nixlore.dev>
In-Reply-To: <169070@nixpkgs.nixlore.dev>
References: <169070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169070#issuecomment-1100920958
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the "compatibility" check in https://github.com/NixOS/nixpkgs/pull/79370 isn't sufficient, and the tooling tries to apply overlays to devicetree files that are not compatible.

If I set a filter with `hardware.deviceTree.filter` that only includes (a) compatible dts, it builds.
