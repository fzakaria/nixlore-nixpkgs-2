From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Sun, 20 Nov 2022 07:46:07 +0000
Message-ID: <181787.rc1027241462@nixpkgs.nixlore.dev>
In-Reply-To: <181787.patch.51edb99f845a@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev> <181787.patch.51edb99f845a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#discussion_r1027241462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wangle/default.nix b/pkgs/development/libraries/wangle/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeDir = "../wangle";
> +
> +  cmakeFlags = [
> +    "-Wno-dev"
> +  ] ++ (lib.optionals stdenv.isDarwin [
> +    "-DBUILD_TESTS=off" # Tests fail on Darwin due to missing utimensat

We don't need () here
