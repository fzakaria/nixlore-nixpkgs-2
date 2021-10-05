From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proot: 20190510 -> 5.2.0
Date: Tue, 05 Oct 2021 21:46:54 +0000
Message-ID: <140197.rc722731225@nixpkgs.nixlore.dev>
In-Reply-To: <140197.rc720908214@nixpkgs.nixlore.dev>
References: <140197@nixpkgs.nixlore.dev> <140197.rc720908214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140197#discussion_r722731225
X-GitHub-Login: SuperSandro2000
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

> What is the difference?

The URL redirects to the one I suggested. If you open the patch in your browser you will always end up on the second one. You don't know what GitHub does with the redirect in the future. Also PRs shouldn't be fetched.
