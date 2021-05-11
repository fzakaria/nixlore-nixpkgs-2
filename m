From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin packages: Get ready for cross
Date: Tue, 11 May 2021 04:06:29 +0000
Message-ID: <122527.rc629831150@nixpkgs.nixlore.dev>
In-Reply-To: <122527.patch.7bba32a069ae@nixpkgs.nixlore.dev>
References: <122527@nixpkgs.nixlore.dev> <122527.patch.7bba32a069ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122527#discussion_r629831150
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/configd/default.nix b/pkgs/os-specific/darwin/apple-source-releases/configd/default.nix
> @@ -127,78 +127,78 @@ appleDerivation {
> [...]
> -    cc -I. -Ihelper -Iderived -F. -c VPNTunnel.c -o VPNTunnel.o
> -    cc -I. -Ihelper -Iderived -F. -c derived/helperUser.c -o helperUser.o
> -    cc -I. -Ihelper -Iderived -F. -c reachability/SCNetworkReachabilityServer_client.c -o SCNetworkReachabilityServer_client.o
> -    cc -I. -Ihelper -Iderived -F. -c reachability/rb.c -o rb.o
> -    cc -I. -Ihelper -Iderived -F. -c derived/SystemConfiguration_vers.c -o SystemConfiguration_vers.o
> -
> -    cc -dynamiclib *.o -install_name $out/Library/Frameworks/SystemConfiguration.framework/SystemConfiguration -dead_strip -framework CoreFoundation -single_module -o SystemConfiguration.framework/SystemConfiguration
> +    ${stdenv.cc.targetPrefix or ""}cc -I. -Ihelper -Iderived -F. -c SCSchemaDefinitions.c -o SCSchemaDefinitions.o

```suggestion
    $CC -I. -Ihelper -Iderived -F. -c SCSchemaDefinitions.c -o SCSchemaDefinitions.o
```
