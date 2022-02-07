From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Mon, 07 Feb 2022 00:19:56 +0000
Message-ID: <155108.rc800254802@nixpkgs.nixlore.dev>
In-Reply-To: <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r800254802
X-GitHub-Login: SuperSandro2000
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

```suggestion
  checkInputs = [
    bc
    perl
    perlPackages.DigestMD5
    (python38.withPackages (ps: with ps; [ numpy scipy ]))
  ] ++ lib.optionals withMPI [ mpi openssh ];
```

Why can't we use python3 which points to python39? python38 is no longer good maintained might just fall apart next week.
