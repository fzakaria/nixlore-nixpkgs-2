From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: symlink libcef instead of copy
Date: Fri, 06 Oct 2023 20:43:17 +0000
Message-ID: <259216.rc1349306188@nixpkgs.nixlore.dev>
In-Reply-To: <259216.patch.a2a894536e29@nixpkgs.nixlore.dev>
References: <259216@nixpkgs.nixlore.dev> <259216.patch.a2a894536e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259216#discussion_r1349306188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -145,6 +145,9 @@ stdenv.mkDerivation rec {
>        blackmagic-desktop-video
>      ];
>    in ''
> +    #Remove libcef before patchelf, otherwise it will fail
> +    rm  $out/lib/obs-plugins/libcef.so

```suggestion
    # remove libcef before patchelf, otherwise it will fail
    rm $out/lib/obs-plugins/libcef.so
```
