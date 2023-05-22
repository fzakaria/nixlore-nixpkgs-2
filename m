From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.3331 -> 1.7.4554
Date: Mon, 22 May 2023 20:45:53 +0000
Message-ID: <219156.rc1201067194@nixpkgs.nixlore.dev>
In-Reply-To: <219156.rc1199166967@nixpkgs.nixlore.dev>
References: <219156@nixpkgs.nixlore.dev> <219156.rc1199166967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219156#discussion_r1201067194
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidyaml/default.nix b/pkgs/development/libraries/rapidyaml/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "biojppm";
> +    repo = pname;
> +    fetchSubmodules = true;
> +    rev = "v${version}";
> +    sha256 = "sha256-1/P6Szgng94UU8cPFAtOKMS+EmiwfW/IJl2UTolDU5s=";
> +  };
> +
> +  nativeBuildInputs = [ cmake git ];

Git is required for a function of a submodule (that is in turn a submodule).
It's not actually used in the main project that we care about.
