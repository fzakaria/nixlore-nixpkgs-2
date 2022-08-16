From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix screencast
Date: Tue, 16 Aug 2022 09:41:48 +0000
Message-ID: <186454.rc946555409@nixpkgs.nixlore.dev>
In-Reply-To: <186454.patch.1956a2f9a54c@nixpkgs.nixlore.dev>
References: <186454@nixpkgs.nixlore.dev> <186454.patch.1956a2f9a54c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186454#discussion_r946555409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -160,6 +160,22 @@ let
>        ./patches/no-build-timestamps.patch
>        # For bundling Widevine (DRM), might be replaceable via bundle_widevine_cdm=true in gnFlags:
>        ./patches/widevine-79.patch
> +    ] ++ optionals (lib.versionOlder version "105") [

Do we really need this? I don't think we have older chromium browser in tree, do we?
