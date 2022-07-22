From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-decoder: init at 0.3.1
Date: Fri, 22 Jul 2022 14:07:28 +0000
Message-ID: <181560.rc927689094@nixpkgs.nixlore.dev>
In-Reply-To: <181560.patch.a9580517c3f3@nixpkgs.nixlore.dev>
References: <181560@nixpkgs.nixlore.dev> <181560.patch.a9580517c3f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181560#discussion_r927689094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6696,6 +6696,8 @@ with pkgs;
>  
>    gnome-desktop = callPackage ../development/libraries/gnome-desktop { };
>  
> +  gnome-decoder = callPackage ../applications/graphics/gnome-decoder { };

```suggestion
  gnome-decoder = callPackage ../applications/graphics/gnome-decoder {
    inherit (gst_all_1) gstreamer gst-plugins-base;
    gst-plugins-bad = gst_all_1.gst-plugins-bad.override { enableZbar = true; }
  };
```
