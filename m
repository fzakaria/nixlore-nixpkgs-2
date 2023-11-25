From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Sat, 25 Nov 2023 06:00:42 +0000
Message-ID: <260902.rc1404750075@nixpkgs.nixlore.dev>
In-Reply-To: <260902.patch.a08e49d5d252@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev> <260902.patch.a08e49d5d252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1404750075
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/preload/package.nix b/pkgs/by-name/pr/preload/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    make sysconfigdir=$out/etc/conf.d install
> +  '';
> +
> +  meta = with lib; {
> +    description = "Makes applications run faster by prefetching binaries and shared objects";
> +    homepage = "https://sourceforge.net/projects/preload";
> +    license = licenses.gpl2Only;
> +    platforms = lib.platforms.unix;

`platforms` should be more limited.

Builds fail on two darwin platforms because the `readahead` system call is missing.  Check the CI log for more info.
