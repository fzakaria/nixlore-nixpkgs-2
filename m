From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Thu, 03 Aug 2023 20:45:27 +0000
Message-ID: <235041.c1664626165@nixpkgs.nixlore.dev>
In-Reply-To: <235041@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#issuecomment-1664626165
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `dotnetCorePackages.sdk_6_0` or `dotnet-sdk` the realpath of the binary is `$out/dotnet`, `$out/bin/dotnet` is just a symlink to that.

When using `dotnetCorePackage.combinePackages [ ... ]` it's almost the same, however, the `$out/bin/dotnet` symlink has been wrapped with `wrapProgram`, thus breaking the symlink chain. Maybe, if `$out/dotnet` was wrapped instead of the `$out/bin/dotnet`, there could be a semi-consistent way of knowing the dotnet directory location using `dirname $(realpath $(which dotnet))`.

---

By the way, could someone please send in the result of `which dotnet` for them? That way I could see if there's a difference between my result and theirs.
