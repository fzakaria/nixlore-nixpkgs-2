From: "christianparpart" <christianparpart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Fri, 01 Dec 2023 09:24:13 +0000
Message-ID: <238711.rc1411827801@nixpkgs.nixlore.dev>
In-Reply-To: <238711.rc1411384749@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev> <238711.rc1411384749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#discussion_r1411827801
X-GitHub-Login: christianparpart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunicode/default.nix b/pkgs/development/libraries/libunicode/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ucd-src = fetchzip {
> +    url = "https://www.unicode.org/Public/${ucd-version}/ucd/UCD.zip";
> +    hash = "sha256-jj6bX46VcnH7vpc9GwM9gArG+hSPbOGL6E4SaVd0s60=";
> +    stripRoot = false;
> +  };
> +in stdenv.mkDerivation (final: {
> +  pname = "libunicode";
> +  version = "unstable-2023-03-05";

(old text start)
um no, not yet? it's about to be released ASAP, but I don't want to give any day-count for that. We want to hunt down some more bugs. It's okay to start with 0.3.12 still, unless you guys (nix packaging team) are okay with pre-release snapshots, then we could do a 0.4.0rc1 today. It's about 2 or 3 bugs that we want to get fixed before release.
(old text end)

EDIT: I just realized this is about `libunicode`, No, please stick with the version you are having. the libunicode 0.4.0 release is specificially for Contour 0.4.0 (to be released asap, as mentioned above). Contour 0.3.12 works best with the respective libunicode 0.3's version :) - sorry for the confusion) :)
