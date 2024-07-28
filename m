From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools ld segfaults when linking haskellPackages.Agda (2.6.2 only?)
Date: Sun, 28 Jul 2024 05:59:28 +0000
Message-ID: <149692.c2254355106@nixpkgs.nixlore.dev>
In-Reply-To: <149692@nixpkgs.nixlore.dev>
References: <149692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-2254355106
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Unfortunately, the test case @alexfmpe provided still crashes on staging-next (with the ld64 upgrade) with the workaround disabled. The [stack trace][1] is similar to the one posted in https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-1258713020, which points to the following code as the likely culprit.~~

~~https://github.com/apple-oss-distributions/ld64/blob/47f477cb721755419018f7530038b272e9d0cdea/src/ld/Resolver.cpp#L1180-L1198~~

~~Next I want to try to get it into a debugger, so I see whether it’s infinitely recursing or the same atom, or if this is a pathological case in ld64 that GHC is triggering.~~

Update: It must be late. I was testing against master. I changed it to download the tarball for staging-next, and the test case passes with the workarounds disabled. It does experience the rpath issue. There probably should be one for the test case’s `lib` directory in addition to GHC’s. The lack of that doesn’t seem like an ld64 issue.

[1]: https://gist.github.com/reckenrode/0b9c90692f52380672205fe20edf1b41
