From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.locust: init at 2.14.1
Date: Sat, 12 Aug 2023 13:17:59 +0000
Message-ID: <199746.rc1292293946@nixpkgs.nixlore.dev>
In-Reply-To: <199746.patch.e2ea65de9bd7@nixpkgs.nixlore.dev>
References: <199746@nixpkgs.nixlore.dev> <199746.patch.e2ea65de9bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199746#discussion_r1292293946
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/locust/default.nix b/pkgs/development/python-modules/locust/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "locustio";
> +    repo = "locust";
> +    rev = version;
> +    hash = "sha256-MKFzEFpDkD8e+ENZN0GAWYipPK9A4SCZZRHG5/5UaNM=";
> +  };
> +
> +  patchPhase = ''
> +     echo 'version = "${version}"' > locust/_version.py

I would use postPatch instead so as not to preempt the full patchingPhase. Alternatively call the `runHook prePatch/postPatch`
