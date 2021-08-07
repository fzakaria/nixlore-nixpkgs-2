From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] librewolf: init at 90.0.2
Date: Sat, 07 Aug 2021 10:02:57 +0000
Message-ID: <132992.rc684613497@nixpkgs.nixlore.dev>
In-Reply-To: <132992.patch.73089e0bbe67@nixpkgs.nixlore.dev>
References: <132992@nixpkgs.nixlore.dev> <132992.patch.73089e0bbe67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132992#discussion_r684613497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/librewolf/default.nix b/pkgs/applications/networking/browsers/librewolf/default.nix
> @@ -0,0 +1,229 @@
> [...]
> +# Only specific GCC versions are supported with branding
> +# https://developer.palemoon.org/build/linux/
> +assert stdenv.cc.isGNU;
> +assert with lib.strings; (
> +  versionAtLeast stdenv.cc.version "4.9"
> +  && !hasPrefix "6" stdenv.cc.version
> +  && versionOlder stdenv.cc.version "11"
> +);

Please use meta.broken for this kind of stuff.
