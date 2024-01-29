From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 29 Jan 2024 17:39:12 +0000
Message-ID: <190129.rc1469969324@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc1468789278@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc1468789278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1469969324
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -934,6 +934,8 @@ with pkgs;
>  
>    dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet {});
>  
> +  dotnet8Packages = recurseIntoAttrs (callPackage ../development/compilers/dotnet/sdk/8 {});

> I guess we can go with dotnetPackages_8. Not a fan of the name, but it solves the ambiguity problem.

Do you mean you prefer `dotnet8Packages`?  I think I prefer the suffix as it seems to be more commonly done that way, and I wouldn't want to add a minor version without a separator (like python).

> I think the .NET 8.0 binary versions should be also available there, ie. dotnetPackages_8.sdk-bin. Then, making the switch over should be a little bit easier.

Before switching any packages over I think we should change the binary packages to also be structured in a similar way to the packages here.  In which case, we shouldn't really have to reference the sdk directly very often.

So imagine we had:

```
dotnetPackages_8-bin = { 
  sdk = dotnetCorePackages.sdk_8_0;
  runtime = dotnetCorePackages.runtime_8_0;
  aspnetcore = dotnetCorePackages.aspnetcore_8_0;
}
```

(This is an example shim.  I doubt we'd actually do it that way, but just to illustrate the new structure...)

A package that might currently do (borrowed from `ryujinx`:

```
{ buildDotnetModule
, dotnetCorePackages
}: buildDotnetModule rec {
  dotnet-sdk = dotnetCorePackages.sdk_8_0;
  dotnet-runtime = dotnetCorePackages.runtime_8_0;
  [...]
```

Could do:

```
{ dotnetPackages_8
}: dotnetPackages_8.buildDotnetModule rec {
```

Then say you want to use the binary version on darwin, you could do:

```
  callPackage ./foo { dotnetPackages_8 = if stdenv.isDarwin then dotnetPackages_8-bin else dotnetPackages_8 };
```
