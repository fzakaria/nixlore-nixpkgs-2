From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildDotnetModule`: `makeWrapperArgs` produces unexpected Bash array elements
Date: Wed, 01 Mar 2023 10:55:21 +0000
Message-ID: <218449.c1449871957@nixpkgs.nixlore.dev>
In-Reply-To: <218449@nixpkgs.nixlore.dev>
References: <218449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218449#issuecomment-1449871957
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spaces can be supported if some quoting is added to `dotnet-fixup-hook.sh`:

```patch
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
index 59df9b319af..0439f97ec88 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
@@ -1,5 +1,6 @@
 # Inherit arguments from the derivation
-makeWrapperArgs=( ${makeWrapperArgs-} )
+local -a derivationMakeWrapperArgs="( ${makeWrapperArgs:-} )"
+makeWrapperArgs=( "${derivationMakeWrapperArgs[@]}" )
 
 # First argument is the executable you want to wrap,
 # the second is the destination for the wrapper.
```

This is also how it's done in Python's build-support: https://github.com/NixOS/nixpkgs/blob/228db2134fbcc1462090f3d7e6b554eaa1b62028/pkgs/development/interpreters/python/wrap.sh#L82-L95
