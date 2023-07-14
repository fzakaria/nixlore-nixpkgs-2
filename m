From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Fri, 14 Jul 2023 17:53:36 +0000
Message-ID: <242681.rc1263995689@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1263995438@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1263995438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1263995689
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/gi-crystal/default.nix b/pkgs/applications/misc/collision/gi-crystal/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "hugopl";
> +    repo = "gi-crystal";
> +    rev = "v${version}";
> +    hash = "sha256-ij4U8BoSNHpkh5SmvoH5anGB/ZdvmC5zDwJCusR/s/c=";
> +  };
> +

The contents of the patch:

```diff
diff -ur a/src/generator/lib_gen.cr b/src/generator/lib_gen.cr
--- a/src/generator/lib_gen.cr	1969-12-31 17:00:01.000000000 -0700
+++ b/src/generator/lib_gen.cr	2023-07-14 11:48:41.509397114 -0600
@@ -10,7 +10,7 @@
 
     private def libraries : Array(String)
       namespace.shared_libraries.map do |library|
-        library[/lib([^\/]+)\.(?:so|.+?\.dylib).*/, 1]
+        library[/(?:\/[^\/]*)+\/lib([^\/]+)\.(?:so|.+?\.dylib).*/, 1]
       end
     end
 

```
