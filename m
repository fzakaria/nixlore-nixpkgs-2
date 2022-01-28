From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: make XWayland support optional
Date: Fri, 28 Jan 2022 10:10:16 +0000
Message-ID: <157002.rc794366711@nixpkgs.nixlore.dev>
In-Reply-To: <157002.rc794088593@nixpkgs.nixlore.dev>
References: <157002@nixpkgs.nixlore.dev> <157002.rc794088593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157002#discussion_r794366711
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -51,7 +50,9 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      runHook preInstall
> -    zig build -Drelease-safe -Dcpu=baseline -Dxwayland -Dman-pages --prefix $out install
> +    zig build -Drelease-safe -Dcpu=baseline ${
> +      lib.optionalString xwaylandSupport "-Dxwayland"
> +      } -Dman-pages --prefix $out install

I figure something like this should work:
```diff
     export HOME=$TMPDIR
   '';

+  zigFlags = [
+    "-Dcpu=baseline"
+    "-Drelease-safe"
+    "-Dman-pages"
+  ] ++ lib.optional xwaylandSupport "-Dxwayland";
+
   installPhase = ''
     runHook preInstall
-    zig build -Drelease-safe -Dcpu=baseline ${
-      lib.optionalString xwaylandSupport "-Dxwayland"
-      } -Dman-pages --prefix $out install
+    zig build ${toString zigFlags} --prefix $out install
     runHook postInstall
   '';
```
@fortuneteller2k, thoughts?
