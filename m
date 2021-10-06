From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proot: 20190510 -> 5.2.0
Date: Wed, 06 Oct 2021 01:27:53 +0000
Message-ID: <140197.rc722819009@nixpkgs.nixlore.dev>
In-Reply-To: <140197.rc720908214@nixpkgs.nixlore.dev>
References: <140197@nixpkgs.nixlore.dev> <140197.rc720908214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140197#discussion_r722819009
X-GitHub-Login: veprbl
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

If the problem is that GitHub can change anything at anytime, then I don't think guessing a more stable URL is such a robust solution to bother manually implementing it for each PR. Would be nice if we had patches mirrored on nixos.org.

> Also PRs shouldn't be fetched.

I was thinking about too, but it appears like the merged PR's are "frozen", so it should be okay. There can be an issue only if the project moves away from GitHub and deletes the old repository.
