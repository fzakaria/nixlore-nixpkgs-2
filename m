From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup: fix building cpp applications after recent glib update
Date: Mon, 10 May 2021 13:52:46 +0000
Message-ID: <122451.rc629378303@nixpkgs.nixlore.dev>
In-Reply-To: <122451.patch.483081eab9bf@nixpkgs.nixlore.dev>
References: <122451@nixpkgs.nixlore.dev> <122451.patch.483081eab9bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122451#discussion_r629378303
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsoup/default.nix b/pkgs/development/libraries/libsoup/default.nix
> @@ -12,6 +12,10 @@ stdenv.mkDerivation rec {
>      sha256 = "11skbyw2pw32178q3h8pi7xqa41b2x4k6q4k9f75zxmh8s23y30p";
>    };
>  
> +  patches = [
> +    ./no-extern-c.patch  # https://gitlab.gnome.org/GNOME/libsoup/-/issues/222

Could you `fetchpatch` https://gitlab.gnome.org/GNOME/libsoup/commit/b5e4f15a09d197b6a9b4b2d78b33779f27d828af.patch instead of including the patch in the source tree?
