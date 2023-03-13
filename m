From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gamescope: 3.11.49 -> 3.11.52-beta6
Date: Mon, 13 Mar 2023 15:34:16 +0000
Message-ID: <219548.rc1134177187@nixpkgs.nixlore.dev>
In-Reply-To: <219548.patch.00398e923cef@nixpkgs.nixlore.dev>
References: <219548@nixpkgs.nixlore.dev> <219548.patch.00398e923cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219548#discussion_r1134177187
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
> @@ -35,10 +46,10 @@ stdenv.mkDerivation {
> [...]
>      repo = "gamescope";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-GRq/b013wFRHzFz2YCulJRtcwzX/dhJKd8dkATSLug0=";
> +    hash = "sha256-2gn6VQfmwwl86mmnRh+J1uxSIpA5x/Papq578seJ3n8=";
>    };
>  
> -  patches = [ ./use-pkgconfig.patch ];
> +  patches = [ ./use-pkgconfig.patch ./fix-openvr-dep-name.patch ./fix-openvr-include.patch ./bump-libdisplay-info-version.patch ./fix-libdisplay-info-dep-name.patch ];

```suggestion
  patches = [
    ./use-pkgconfig.patch
    ./fix-openvr-dep-name.patch
    ./fix-openvr-include.patch
    ./bump-libdisplay-info-version.patch
    ./fix-libdisplay-info-dep-name.patch
  ];
```

If possible, [always] prefer to fetch patches directly from source using `fetchpatch`:
  - referencing the specific commit hash.
  - commenting PR URL above fetchpatch
Like this:
```
# https://github.com/ValveSoftware/openvr/pull/594
(fetchpatch {
  name = "use-correct-CPP11-definition-for-vsprintf_s.patch";
  url = "https://github.com/ValveSoftware/openvr/commit/0fa21ba17748efcca1816536e27bdca70141b074.patch";
  hash = "";
})
```
It's cleaner, easier to establish trust, comes from upstream, etc. Less work too.
