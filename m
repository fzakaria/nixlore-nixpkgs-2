From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Sun, 27 Jun 2021 16:57:33 +0000
Message-ID: <128015.rc659348911@nixpkgs.nixlore.dev>
In-Reply-To: <128015.rc659192688@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev> <128015.rc659192688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#discussion_r659348911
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

Thanks, I thought about that a bit. However, there are several similar upcoming packages using p4est-sc, such as t8code and forestclaw, and I'd like to keep p4est-sc separate as a common point of reference. I also thought about inheriting p4est-sc.configureFlags into p4est, but i might do that some time later. Right now I can just squash and be done with it.
