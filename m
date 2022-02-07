From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Mon, 07 Feb 2022 17:08:13 +0000
Message-ID: <155108.rc800873274@nixpkgs.nixlore.dev>
In-Reply-To: <155108.rc800254802@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.rc800254802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r800873274
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    popd
> +  '';
> +
> +  checkInputs = [ bc
> +                  perl
> +                  perlPackages.DigestMD5
> +                  (python38.withPackages (ps: with ps; [ numpy scipy ]))
> +                ] ++ lib.optionals withMPI [ mpi openssh ];

That's an oversight of mine. Will change that.
