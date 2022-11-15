From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Tue, 15 Nov 2022 14:02:56 +0000
Message-ID: <200914.rc1022824933@nixpkgs.nixlore.dev>
In-Reply-To: <200914.patch.5883f9811c3f@nixpkgs.nixlore.dev>
References: <200914@nixpkgs.nixlore.dev> <200914.patch.5883f9811c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200914#discussion_r1022824933
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -75,62 +76,54 @@
> [...]
> -  ] # Disable whilst Swift isn't supported
> -    ++ lib.optional (!swiftSupport) "--disable-macos-cocoa-cb";
> +  mesonFlags = let
> +    mesonFeatureFlag = feature: flag: "-D${feature}=${if flag then "enabled" else "disabled"}";
> +  in [
> +    "-Ddefault_library=shared"
> +    "-Dlibmpv=true"
> +    (mesonFeatureFlag "libarchive" archiveSupport )

```suggestion
    (mesonFeatureFlag "libarchive" archiveSupport)
```
