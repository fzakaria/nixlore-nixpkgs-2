From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.{shiny, rsconnect_*}: init
Date: Tue, 20 Feb 2024 08:29:38 +0000
Message-ID: <231189.rc1495415989@nixpkgs.nixlore.dev>
In-Reply-To: <231189.patch.cf2dc85a3ae8@nixpkgs.nixlore.dev>
References: <231189@nixpkgs.nixlore.dev> <231189.patch.cf2dc85a3ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231189#discussion_r1495415989
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsconnect-python/default.nix b/pkgs/development/python-modules/rsconnect-python/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    ipykernel
> +  ];
> +
> +  # skip test that tries to use conda
> +  checkPhase = ''
> +    runHook preCheck
> +    # Needed to avoid /homeless-shelter error
> +    export HOME=$(mktemp -d)

when using `pytestCheckHook`, this can be moved to `preCheck`
