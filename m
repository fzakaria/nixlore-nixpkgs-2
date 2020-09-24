From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Thu, 24 Sep 2020 09:07:53 +0000
Message-ID: <98541.rc494158417@nixpkgs.nixlore.dev>
In-Reply-To: <98541.rc493495097@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.rc493495097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r494158417
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/cf-setup-hook.sh b/pkgs/os-specific/darwin/apple-sdk/cf-setup-hook.sh
> @@ -3,7 +3,7 @@ linkSystemCoreFoundationFramework() {
>    # gross! many symbols (such as _OBJC_CLASS_$_NSArray) are defined in system CF, but not
>    # in the opensource release
>    # if the package needs private headers, we assume they also want to link with system CF
> -  NIX_LDFLAGS+=" /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation"
> +  NIX_LDFLAGS+=" @out@/Library/Frameworks/CoreFoundation.framework/CoreFoundation"

This path doesn't exist, but the linker resolves this path to the `.tbd` file. After some testing it seems like the linker behaves the same with all of `.../Foo`, `.../Foo.tbd` and even `.../Foo.some_other_extension`.
