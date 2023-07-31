From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemurs: init at 0.3.1
Date: Mon, 31 Jul 2023 07:58:54 +0000
Message-ID: <246287.rc1278921901@nixpkgs.nixlore.dev>
In-Reply-To: <246287.patch.bc39d2907696@nixpkgs.nixlore.dev>
References: <246287@nixpkgs.nixlore.dev> <246287.patch.bc39d2907696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246287#discussion_r1278921901
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lemurs/default.nix b/pkgs/applications/display-managers/lemurs/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "lemurs";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "coastalwhite";
> +    repo = pname;

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
