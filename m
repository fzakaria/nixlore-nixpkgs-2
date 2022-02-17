From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uniffi-bindgen: init at 0.17.0
Date: Thu, 17 Feb 2022 21:03:01 +0000
Message-ID: <159617.rc809464564@nixpkgs.nixlore.dev>
In-Reply-To: <159617.rc809436199@nixpkgs.nixlore.dev>
References: <159617@nixpkgs.nixlore.dev> <159617.rc809436199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159617#discussion_r809464564
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/uniffi-bindgen/default.nix b/pkgs/development/tools/uniffi-bindgen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mozilla";
> +    repo = "uniffi-rs";
> +    rev = "v${version}";
> +    hash = "sha256-EGyJrW0U/dnKT7OWgd8LehCyvj6mxud3QWbBVyhoK4Y=";
> +  };
> +
> +  cargoPatches = [ ./cargo-lock.patch ];

Seems like `cargoLock.lockFile` alone does not work to generate a lockfile. I added a `cp` in the `postPatch` which then works.
