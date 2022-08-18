From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Thu, 18 Aug 2022 15:43:06 +0000
Message-ID: <187133.c1219649333@nixpkgs.nixlore.dev>
In-Reply-To: <187133@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#issuecomment-1219649333
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Ok, so I've found a new SDK package which is the `runtime.*.Microsoft.DotNet.ILCompiler` package, however, a simple `fetchNuget` is not enough for it, as it requires `patchelf` to work properly.
> > > It is also not fetched on restore time, only publish time.
> > > How should we proceed in this case @IvarWithoutBones?
> >
> > Iwould add this package to SDK packages, and add a comment that #181373 needs to be done for it to work properly. Until then, if we encounter an app that requires this nuget to work, they can always run patchelf on the specific path, similar to `eventstore`
>
> Well, I've run into another issue with this.
>
> In .NET 7 you can add this package by 2 methods (which will result in different package versions being fetched):
> 1. Setting `<PublishAot>true</PublishAot>` which will always use the runtime version (as indicated by the [Native AOT docs](https://docs.microsoft.com/en-us/dotnet/core/deploying/native-aot));
> 2. Manually adding the `Microsoft.DotNet.ILCompiler` package manually (as indicated by the [runtimelabs AOT page](https://github.com/dotnet/runtimelab/blob/ce43f371e1761fe6335f8c63d344e605b892ebe9/docs/using-nativeaot/compiling.md)).
>
> However in .NET 6 and earlier, you can only use method 2.
>
> My suggestion would be to only enable this packages in .NET 7 and up as method 1 is the "official" way, but in 6 and lower don't include them at all.

Theres no need for a special logic. You will need to update the script however, to properly ignore packages that aren't found - when running update for 6.0 this package should not be added.
