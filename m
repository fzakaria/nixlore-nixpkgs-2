From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/build: ensure drv eval didn't error
Date: Fri, 11 Sep 2020 07:49:17 +0000
Message-ID: <97571.c690935957@nixpkgs.nixlore.dev>
In-Reply-To: <97571@nixpkgs.nixlore.dev>
References: <97571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97571#issuecomment-690935957
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents building broken pkgs by building no pkgs at all. :wink:
Reason: `result.value` is always a list, so `lib.isDerivation result.value` is always `false`.
Hence, `packagesWith` always returns an empty list of pkgs to build.
