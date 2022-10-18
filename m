From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 389-ds-base: 2.0.7 -> 2.3.0
Date: Tue, 18 Oct 2022 21:45:03 +0000
Message-ID: <195096.rc998739478@nixpkgs.nixlore.dev>
In-Reply-To: <195096.patch.53580d9f09d2@nixpkgs.nixlore.dev>
References: <195096@nixpkgs.nixlore.dev> <195096.patch.53580d9f09d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195096#discussion_r998739478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
> @@ -1,144 +1,117 @@
> [...]
> -    sha256 = "sha256-aM1qo+yHrCFespPWHv2f25ooqQVCIZGaZS43dY6kiC4=";
> +    sha256 = "sha256-GnntF0UaufDrgcM6FFFdwxwVoU9Hu2NXTW1A2lTb6T4=";
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook pkg-config doxygen ];
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = "${src}/src/Cargo.lock";
> +  };

I think that is IFD and not allowed those ofborg fails.
