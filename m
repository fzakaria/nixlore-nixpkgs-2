From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Mon, 17 May 2021 15:02:07 +0000
Message-ID: <123298.rc633610860@nixpkgs.nixlore.dev>
In-Reply-To: <123298.patch.61e49ba58b48@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev> <123298.patch.61e49ba58b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#discussion_r633610860
X-GitHub-Login: jtojnar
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

Why not fetch the patch?
