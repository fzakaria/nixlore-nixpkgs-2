From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemurs: init at 0.3.1
Date: Mon, 31 Jul 2023 07:59:14 +0000
Message-ID: <246287.rc1278922268@nixpkgs.nixlore.dev>
In-Reply-To: <246287.patch.bc39d2907696@nixpkgs.nixlore.dev>
References: <246287@nixpkgs.nixlore.dev> <246287.patch.bc39d2907696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246287#discussion_r1278922268
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lemurs/default.nix b/pkgs/applications/display-managers/lemurs/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "lemurs";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "coastalwhite";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-6mNSLEWafw8yDGnemOhEiK8FTrBC+6+PuhlbOXTGmN0=";

Use `hash` in place of `sha256`.

This is optional since it could be automatized treewide at some point.

The idea is to avoid using `sha256` as attribute and use `hash` everywhere.

Since there could be different hashing algorithms in use, this make sense.
