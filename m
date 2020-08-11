From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openems: init at unstable-2020-02-15
Date: Tue, 11 Aug 2020 17:38:24 +0000
Message-ID: <95196.rc468751679@nixpkgs.nixlore.dev>
In-Reply-To: <95196.patch.6ba2a60e283d@nixpkgs.nixlore.dev>
References: <95196@nixpkgs.nixlore.dev> <95196.patch.6ba2a60e283d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95196#discussion_r468751679
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openems/default.nix b/pkgs/applications/science/electronics/openems/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    boost
> +    zlib
> +    csxcad
> +    (octave.override { inherit hdf5; })
> +    (if withQcsxcad then qcsxcad else null)
> +    (if withMPI then openmpi else null)
> +    (if withHyp2mat then hyp2mat else null)
> +  ];

I would prefer using optionals
```suggestion
    (octave.override { inherit hdf5; }) ]
    ++ lib.optionals withQcsxcad [ qcsxcad ]
    ++ lib.optionals withMPI [ openmpi ]
    ++ lib.optionals withHyp2mat [ hyp2mat ];
```
