From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Mon, 15 Aug 2022 18:35:22 +0000
Message-ID: <182409.c1215592669@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1215592669
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I had in mind was the following:

```diff
diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
index e2f48f7d1c3..1e23b968629 100644
--- a/pkgs/development/tools/omnisharp-roslyn/default.nix
+++ b/pkgs/development/tools/omnisharp-roslyn/default.nix
@@ -63,7 +63,8 @@ buildDotnetModule rec {
     # likely will NOT want the .NET 6 runtime running it (as it'll use that to
     # detect the SDKs for its own use, so it's better to let it find it in PATH).
     makeWrapper $out/lib/omnisharp-roslyn/OmniSharp $out/bin/OmniSharp \
-      --prefix LD_LIBRARY_PATH : ${sdk_6_0.icu}/lib
+      --prefix LD_LIBRARY_PATH : ${sdk_6_0.icu}/lib \
+      --set-default DOTNET_ROOT ${sdk_6_0}
 
     # Delete files to mimick hacks in https://github.com/OmniSharp/omnisharp-roslyn/blob/bdc14ca/build.cake#L594
     rm $out/lib/omnisharp-roslyn/NuGet.*.dll
```

This way people could set DOTNET_ROOT to the result of `dotnetCorePackages.combinePackages` which will make it find the required SDK info to work with 3.1, 5.0, 6.0 and 7.0 projects as well as being able to work with the preview .NET 7 SDK.
If we use `--set` instead, the user won't be able to customize this without being forced to vendor the package into their own config or hack around with `overrideAttrs`.
