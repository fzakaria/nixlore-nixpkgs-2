From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Wed, 03 Apr 2024 03:56:14 +0000
Message-ID: <248547.c2033482691@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-2033482691
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which has something called [ld-floxlib](https://github.com/flox/flox/blob/293625693b11ec74ef78520c485c2943162f9b44/pkgdb/src/ld-floxlib.c#L2) which uses LD_AUDIT to achieve similar semantics as what this PR is trying to achieve, but without patching glibc.

Yes, we use LD_AUDIT as an alternative and less commonly used mechanism to guide dynamic loading. This also helps avoid invalidating the cache. Let me see if there are some portions of the approach and lessons learned along the way that might be helpful.
