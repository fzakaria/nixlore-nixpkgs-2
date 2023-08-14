From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix useDotnetFromEnv's DOTNET_ROOT detection
Date: Mon, 14 Aug 2023 17:15:01 +0000
Message-ID: <249091.c1677737004@nixpkgs.nixlore.dev>
In-Reply-To: <249091@nixpkgs.nixlore.dev>
References: <249091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249091#issuecomment-1677737004
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you test using the result of `combinePackages` outside of Nix (ie. by building a project with the `dotnet` cli or running a framework-dependant binary). Cause I think that the wrapper with the `icu` library was included for this reason - otherwise in such an usage dotnet can't with the globalization lib

I have not tested this, because I don't really know many packages using multi-versioned SDKs.
However, considering that this `icu` wrapping was only included in `combinePackages` and not the standalone packages, I'd believe that an `icu` dependent project using a single SDK would also have an issue.

That said, I don't really know how or why the `icu` is used, or why it's in a different library if it's so important.
