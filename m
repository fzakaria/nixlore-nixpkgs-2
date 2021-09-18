From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spot: Build an optimised binary, to drop CPU usage: 70% -> 10%
Date: Sat, 18 Sep 2021 11:41:57 +0000
Message-ID: <138412.c922263757@nixpkgs.nixlore.dev>
In-Reply-To: <138412@nixpkgs.nixlore.dev>
References: <138412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138412#issuecomment-922263757
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We build with `-O2` by default. I guess this is due to https://github.com/xou816/spot/blob/1bebe50aa8f04fc1f4b5d9fff0b298698dbc5685/build-aux/cargo.sh#L13, which does not handle plain `buildtype`. And maybe we need to pass optimized rust buildflags similarly like we do for C flags.
