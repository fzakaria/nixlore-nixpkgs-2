From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dafny: 2.3.0 -> 3.7.3
Date: Mon, 08 Aug 2022 21:12:25 +0000
Message-ID: <185327.c1208615483@nixpkgs.nixlore.dev>
In-Reply-To: <185327@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327#issuecomment-1208615483
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, here are my findings:

:one: For the first issue (dotnet restore accessing the internet) the issue comes from `dotnet-tools.json` that dotnet restore tries to download but that are not picked by the dependency generation script for some reason. As there are only two of them, we could generate them manually.

All it took was to find this idea ;-) :

```diff
diff --git a/pkgs/development/dotnet-modules/dafny-deps.nix b/pkgs/development/dotnet-modules/dafny-deps.nix
index f2dd2b03661..35949673dd6 100644
--- a/pkgs/development/dotnet-modules/dafny-deps.nix
+++ b/pkgs/development/dotnet-modules/dafny-deps.nix
@@ -1,4 +1,8 @@
 { fetchNuGet }: [
+  # These two are added manually as they come from /dotnet-tools.json
+  (fetchNuGet { pname = "CocoR"; version = "2014.12.24"; sha256 = "0ps8h7aawkcc1910qnh13llzb01pvgsjmg862pxp0p4wca2dn7a2"; })
+  (fetchNuGet { pname = "dotnet-format"; version = "5.1.250801"; sha256 = "1i0icx2yyp9141rjb2a221a71fvsy0knrfyvv631vb56r8fnsywh"; })
+  # Generated stuff
   (fetchNuGet { pname = "Boogie.AbstractInterpretation"; version = "2.15.6"; sha256 = "0pdliiwc4185dm0skkafzz79njigyg5jq704mka928x51yrpl7mp"; })
   (fetchNuGet { pname = "Boogie.BaseTypes"; version = "2.15.6"; sha256 = "1mqibpc1d9vgi7lknys8l4jvl25h9n0h72msvjkdyr5n1821g00q"; })
   (fetchNuGet { pname = "Boogie.CodeContractsExtender"; version = "2.15.6"; sha256 = "1h6r1ak2c85gascfpi4k8cfgn2k95bd0racxg0m2mhcqnb9wc9rz"; })
```


:two: I think gradle is used to generate only a single executable jar file from a few internal file. We could patch it out and call java directly, or try to add gradle as a dependency, but then we have to look into how gradle packages are built within nixpkgs, and provide the same prefetched dependencies as with nuget. Or take the one you generated and add it to the build ? Or maybe extract it from the upstream binary ?
