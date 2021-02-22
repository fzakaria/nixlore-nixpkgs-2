From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Mon, 22 Feb 2021 01:04:05 +0000
Message-ID: <108354.rc579898449@nixpkgs.nixlore.dev>
In-Reply-To: <108354.patch.e3c1b424a4fd@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev> <108354.patch.e3c1b424a4fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#discussion_r579898449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  postUnpack = ''
> +    cp -vr ${osmbinary}/* source/third_party/OSM-binary/
> +    cp -vr ${date}/* source/third_party/date/
> +    chmod -R +w source/third_party
> +  '';
> +
> +  patches = [
> +    # Can't use fetchpatch as upstream commit also updates changelog, causing conflict:

fetchpatch can ignore files. Please use that feature instead.

fetchpatch {
  url = "https://github.com/valhalla/valhalla/commit/0538e2562e858896e517d1a3e09e8158f697e184.patch";
  sha256 = "...";
  excludes = "CHANGELOG.md";
}
