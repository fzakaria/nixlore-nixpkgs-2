From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxd: reduce closure size by splitting it into it's own output
Date: Sun, 10 Dec 2023 20:03:35 +0000
Message-ID: <254766.rc1421808234@nixpkgs.nixlore.dev>
In-Reply-To: <254766.patch.e05a981d057a@nixpkgs.nixlore.dev>
References: <254766@nixpkgs.nixlore.dev> <254766.patch.e05a981d057a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254766#discussion_r1421808234
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
> @@ -62,11 +62,4 @@ stdenv.mkDerivation {
> [...]
>    __impureHostDeps = [ "/dev/ptmx" ];
> -
> -  # To fix the trouble in vim73, that it cannot cross-build with this patch
> -  # to bypass a configure script check that cannot be done cross-building.
> -  # http://groups.google.com/group/vim_dev/browse_thread/thread/66c02efd1523554b?pli=1
> -  # patchPhase = ''
> -  #   sed -i -e 's/as_fn_error.*int32.*/:/' src/auto/configure
> -  # '';

Removing this block seems off-topic. Factor out in a separate commit?
