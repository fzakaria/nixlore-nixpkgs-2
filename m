From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Mon, 17 May 2021 19:09:21 +0000
Message-ID: <123298.rc633794971@nixpkgs.nixlore.dev>
In-Reply-To: <123298.rc633610860@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev> <123298.rc633610860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#discussion_r633794971
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -78,6 +81,32 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://bug-225856-attachments.webkit.org/attachment.cgi?id=428797";
> +      sha256 = "sha256-ffo5p2EyyjXe3DxdrvAcDKqxwnoqHtYBtWod+1fOjMU=";
> +      excludes = [ "Source/WebCore/ChangeLog" ];
> +    })
> +
> +    # https://bugs.webkit.org/show_bug.cgi?id=225850
> +    ./428774.patch # https://bug-225850-attachments.webkit.org/attachment.cgi?id=428774

Because it won't apply, and an additional change to IPCSemaphore.cpp is needed for the current version.
