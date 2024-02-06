From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Tue, 06 Feb 2024 07:55:38 +0000
Message-ID: <248547.c1928959521@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1928959521
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would be a complete game changer for Python and numerical computing on Nix.

Agreed! I have been trying various approaches for years at this point, but all approaches had their downsides with respect to dependencies on native libraries (either the pollution caused by `LD_LIBRARY_PATH`, or the patching of upstream Python libraries to play nice with Nix).

One thing I'm not sure about though: given the following,

> LD_FALLBACK_PATH has the same semantics as LD_LIBRARY_PATH but unlike
LD_LIBRARY_PATH, instead of having the highest priority, it has the second-lowest
(it gets used just before the default system directories).

If we ever upstream this patch, wouldn't we be in the same situation as with `LD_LIBRARY_PATH`? That is, wouldn't setting `LD_FALLBACK_PATH` cause binaries provided by the OS to load Nix libraries as well? Since we would be passing that environment variable on to child processes?
