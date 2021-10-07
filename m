From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proot: 20190510 -> 5.2.0
Date: Thu, 07 Oct 2021 20:11:17 +0000
Message-ID: <140197.rc724498237@nixpkgs.nixlore.dev>
In-Reply-To: <140197.rc720908214@nixpkgs.nixlore.dev>
References: <140197@nixpkgs.nixlore.dev> <140197.rc720908214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140197#discussion_r724498237
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/proot/default.nix b/pkgs/tools/system/proot/default.nix
> @@ -19,8 +24,15 @@ stdenv.mkDerivation {
> [...]
> -  nativeBuildInputs = [ docutils ] ++ lib.optional enablePython swig;
> +  buildInputs = [ ncurses libarchive talloc ] ++ lib.optional enablePython python3;
> +  nativeBuildInputs = [ pkg-config docutils ] ++ lib.optional enablePython swig;
> +  patches = [
> +    # without this patch the package does not build with python>3.7
> +    (fetchpatch {
> +      url = "https://github.com/proot-me/proot/pull/285.patch";
> +      sha256= "1vncq36pr4v0h63fijga6zrwlsb0vb4pj25zxf1ni15ndxv63pxj";

i'd rather use the "official release" + PR patchfiles instead of fetching a revision from the repository which is not associated to the release.
I also think that the proposed url is more likely to change than the one i chose. The backend server which provides the patch may change at some point but the entry point will most likely not (however you can of course never be sure about SaaS).
