From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Sat, 10 Oct 2020 15:31:16 +0000
Message-ID: <100085.rc502802183@nixpkgs.nixlore.dev>
In-Reply-To: <100085.patch.4600ea9c31f9@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev> <100085.patch.4600ea9c31f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#discussion_r502802183
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/miranda/default.nix b/pkgs/development/compilers/miranda/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    url = "https://www.cs.kent.ac.uk/people/staff/dat/miranda/src/mira-${builtins.replaceStrings [ "." ] [ "" ] version}-src.tgz";
> +    sha256 = "1sqn031agwwgq3pka55pxd6m22dagmkxjhbwrni8gpigihg2h72j";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  configurePhase = ''
> +    patchShebangs quotehostinfo

Could you move this to the other phase in the bottom, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
