From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] easyeffects: 6.1.3 -> 6.2.3
Date: Tue, 08 Feb 2022 15:58:00 +0000
Message-ID: <158626.rc801792220@nixpkgs.nixlore.dev>
In-Reply-To: <158626.rc801788450@nixpkgs.nixlore.dev>
References: <158626@nixpkgs.nixlore.dev> <158626.rc801788450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158626#discussion_r801792220
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
> @@ -4,11 +4,12 @@
>  , fetchFromGitHub
>  , calf
>  , fftwFloat
> +, fmt
>  , glib
>  , glibmm

> anonymous function at /home/jtojnar/Projects/nixpkgs/pkgs/applications/audio/easyeffects/default.nix:1:1 called with unexpected argument 'glibmm'

means that you also need to remove `glibmm` from being passed in `all-packages.nix`.

```patch
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21653,9 +21653,7 @@ with pkgs;
 
   libpulseaudio = libpulseaudio-vanilla;
 
-  easyeffects = callPackage ../applications/audio/easyeffects {
-    glibmm = glibmm_2_68;
-  };
+  easyeffects = callPackage ../applications/audio/easyeffects { };
 
   pulseeffects-legacy = callPackage ../applications/audio/pulseeffects-legacy {
     boost = boost172;
```
