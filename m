From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.37.116 -> 1.38.109 and fix VAAPI/Vulkan
Date: Fri, 29 Apr 2022 21:00:54 +0000
Message-ID: <170655.rc862149506@nixpkgs.nixlore.dev>
In-Reply-To: <170655.rc861893648@nixpkgs.nixlore.dev>
References: <170655@nixpkgs.nixlore.dev> <170655.rc861893648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170655#discussion_r862149506
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -41,63 +40,61 @@
> [...]
> -  xdg-utils
> -  xorg.libxcb
> -  zlib
> -];
> +let
> +  opusWithCustomModes = libopus.override {
> +    withCustomModes = true;
> +  };

I feel like I'm not smart enough to understand the exact issues at play here (yes, I know that there can be things such as binary incompatibilities, but not quite sure what the blast radius would be here) so maybe I'll just drop that part of changes – I mimicked it from the Chrome packages on the assumption that Brave shares a lot of things with Chrome, but the package seemed to work okay without it so far, so maybe it's better to drop it to get the PR in faster and if it turns out it makes a difference, there always can be a follow-up PR.
