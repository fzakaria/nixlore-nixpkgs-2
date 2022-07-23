From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkg: init at 0.4.0
Date: Sat, 23 Jul 2022 00:00:11 +0000
Message-ID: <182362.rc928048979@nixpkgs.nixlore.dev>
In-Reply-To: <182362.patch.913cbfda3332@nixpkgs.nixlore.dev>
References: <182362@nixpkgs.nixlore.dev> <182362.patch.913cbfda3332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182362#discussion_r928048979
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apkg/default.nix b/pkgs/tools/package-management/apkg/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  makeWrapperArgs = [ # deps for `srcpkg` operation for other distros; could be optional
> +    "--prefix" "PATH" ":" (lib.makeBinPath [ gitMinimal rpm dpkg fakeroot ])
> +  ];
> +
> +  checkInputs = with python3Packages; [ pytest ];
> +  checkPhase = "py.test"; # inspiration: .gitlab-ci.yml

Missing the `runHook preCheck` and `runHook postCheck`.
