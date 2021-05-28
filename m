From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine{Unstable,Staging}: 6.7 -> 6.9
Date: Fri, 28 May 2021 10:23:29 +0000
Message-ID: <124691.rc641442464@nixpkgs.nixlore.dev>
In-Reply-To: <124691.rc641324047@nixpkgs.nixlore.dev>
References: <124691@nixpkgs.nixlore.dev> <124691.rc641324047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124691#discussion_r641442464
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
> @@ -80,15 +80,10 @@ in stdenv.mkDerivation rec {
> [...]
> -    (fetchpatch {
> -      url = "https://github.com/robbert-vdh/yabridge/commit/93df3fa1da6ffcc69a5b384ba04e3da7c5ef23ef.patch";
> -      sha256 = "sha256-//8Dxolqe6n+aFo4yVnnMR9kSq/iEFE0qZPvcIBehvI=";
> -    })
> +    # Fix for wine 6.8+ (remove patch in next release):
> +    # Patch is not directly fetched from upstream, because it causes a conflict in the CHANGELOG.
> +    # This copy has that changes removed.
> +    ./wine-6.8.patch

@SFrijters  Also note, that 6.9 staging almost brownbag (dx11 games don't  work at all).
```
   staging = fetchFromGitHub rec {
     # https://github.com/wine-staging/wine-staging/releases
     inherit (unstable) version;
-    sha256 = "sha256-hLst6vrg8qFiT7QM9nOQ9dziaVLyUw0I6In8E9waod0=";
+    sha256 = "sha256-g0NmiypafOAmKDRoRf4uz5NnhFo6uga0fKYNCF29jbE=";
     owner = "wine-staging";
     repo = "wine-staging";
-    rev = "v${version}";
+    #rev = "v${version}";
+    # FIXME: replace with line above with 6.10 release
+    # Fix https://bugs.winehq.org/show_bug.cgi?id=51172
+    rev = "5bbe3e47a559b3c04bc8791e0b398a271c772af7"; 
 
     # Just keep list empty, if current release haven't broken patchsets
-    disabledPatchsets = [ ];
+    # Actually only "d3d11-Deferred_Context" cause problems, two others only dependencies
+    # see FIXME above
+    disabledPatchsets = [ "d3d11-Deferred_Context" "wined3d-CSMT_Main" "nvapi-Stub_DLL" "nvcuvid-CUDA_Video_Support" "nvencodeapi-Video_Encoder" ];
   };
```
(next commit after tag on staging, +some disabling, because I can't add third commit there, but skip second one.
probably we need some postStagingPatches as well)
