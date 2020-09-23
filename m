From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Wed, 23 Sep 2020 11:50:24 +0000
Message-ID: <98541.rc493495097@nixpkgs.nixlore.dev>
In-Reply-To: <98541.patch.3456ef6f300d@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.patch.3456ef6f300d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r493495097
X-GitHub-Login: LnL7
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

Hmm, does this still exist? That is basically the dylib of a framework.
