From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.66 -> 2.67; fix build with fresh ghostscript
Date: Sun, 08 Nov 2020 18:17:57 +0000
Message-ID: <103141.rc519459310@nixpkgs.nixlore.dev>
In-Reply-To: <103141.rc519458436@nixpkgs.nixlore.dev>
References: <103141@nixpkgs.nixlore.dev> <103141.rc519458436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103141#discussion_r519459310
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/asymptote/default.nix b/pkgs/tools/graphics/asymptote/default.nix
> @@ -1,24 +1,32 @@
> [...]
>  
> +  patches =
> +    (stdenv.lib.optional (stdenv.lib.versionOlder version "2.68")
> +      (fetchpatch {
> +        url = "https://github.com/vectorgraphics/asymptote/commit/3361214340d58235f4dbb8f24017d0cd5d94da72.patch";
> +        sha256 = "sha256:1z2b41x8v7683myd45lq6niixpdjy0b185x0xl61130vrijhq5nm";
> +      }))
> +  ;

You mean semicolon hanging so that more patches could if something comes up be added with cleaner diff?
