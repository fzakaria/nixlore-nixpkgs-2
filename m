From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenacity: unstable-2021-10-18 -> unstable-2022-06-30
Date: Sun, 20 Nov 2022 06:15:26 +0000
Message-ID: <199580.rc1027232022@nixpkgs.nixlore.dev>
In-Reply-To: <199580.patch.a893ab250980@nixpkgs.nixlore.dev>
References: <199580@nixpkgs.nixlore.dev> <199580.patch.a893ab250980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199580#discussion_r1027232022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tenacity/default.nix b/pkgs/applications/audio/tenacity/default.nix
> @@ -48,15 +49,23 @@
> [...]
> +    rev = "91f8b4340b159af551fff94a284c6b0f704a7932";
> +    sha256 = "sha256-4VWckXzqo2xspw9eUloDvjxQYbsHn6ghEDw+hYqJcCE=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/wxwidgets-gtk3-3.1.6-plus.patch?h=tenacity-wxgtk3-git&id=c2503538fa7d7001181905988179952d09f69659";
> +      postFetch = "echo >> $out";

Wouldn't this overwrite the patch?
