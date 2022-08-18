From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Thu, 18 Aug 2022 13:44:18 +0000
Message-ID: <187133.c1219512247@nixpkgs.nixlore.dev>
In-Reply-To: <187133@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#issuecomment-1219512247
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, so I've found a new SDK package which is the `runtime.*.Microsoft.DotNet.ILCompiler` package, however, a simple `fetchNuget` is not enough for it, as it requires `patchelf` to work properly.
> 
> It is also not fetched on restore time, only publish time.
> 
> How should we proceed in this case @IvarWithoutBones?

 Iwould add this package to SDK packages, and add a comment that https://github.com/NixOS/nixpkgs/issues/181373 needs to be done for it to work properly.
Until then, if we encounter an app that requires this nuget to work, they can always run patchelf on the specific path, similar to `eventstore`
