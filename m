From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meep: init at 1.25.0
Date: Mon, 06 Feb 2023 16:10:12 +0000
Message-ID: <214924.rc1097599091@nixpkgs.nixlore.dev>
In-Reply-To: <214924.rc1097535763@nixpkgs.nixlore.dev>
References: <214924@nixpkgs.nixlore.dev> <214924.rc1097535763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214924#discussion_r1097599091
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    "--with-openmp"
> +    "--enable-maintainer-mode"
> +  ];
> +
> +  passthru = { inherit mpi; };
> +
> +  doCheck = true;
> +  checkPhase = ''

Yeah, that is correct. Then again checking those two is better than not checking them. Only when `sim.run()` is called, MPI is actually used and the MPI runtime errors pop up. Specifically, the undefined references mentioned in the above comment are not found otherwise. This is the basic example from the MEEP manual: https://meep.readthedocs.io/en/latest/Python_Tutorials/Basics/
Verifying the results numerically is certainly more difficult as it produces volumetric data. Conclusion; I would not boil it down to something below an actually running simulation or remove it, but if you have a good idea how to also verify the results let me know :)
