From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Sun, 27 Jun 2021 11:25:47 +0000
Message-ID: <128015.rc659306249@nixpkgs.nixlore.dev>
In-Reply-To: <128015.rc659192688@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev> <128015.rc659192688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#discussion_r659306249
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/p4est-sc/default.nix b/pkgs/development/libraries/science/math/p4est-sc/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  '';
> +  preConfigure = ''
> +    echo "2.8.0" > .tarball-version
> +    ${if mpiSupport then "unset CC" else ""}
> +  '';
> +
> +  configureFlags = [ ]
> +    ++ lib.optional debugEnable "--enable-debug"

Thanks for your hints so far. The packages look a lot cleaner now.

The above is for symmetry between p4est:

    configureFlags = [ "--with-sc=${p4est-sc}" ]
      ++ lib.optional debugEnable "--enable-debug"
      ++ lib.optional mpiSupport "--enable-mpi"
    ; 

and p4est-sc:

    configureFlags = [ ]
      ++ lib.optional debugEnable "--enable-debug"
      ++ lib.optional mpiSupport "--enable-mpi"
    ;

Just wondering whether you could let that slide as a matter of style. Alternatively, I might offer:

    configureFlags =
         lib.optional debugEnable "--enable-debug"
      ++ lib.optional mpiSupport "--enable-mpi"
    ;
