From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atsi: init at 0.0.11
Date: Sun, 06 Aug 2023 11:59:03 +0000
Message-ID: <185105.rc1285208120@nixpkgs.nixlore.dev>
In-Reply-To: <185105.patch.7d0f35d71e74@nixpkgs.nixlore.dev>
References: <185105@nixpkgs.nixlore.dev> <185105.patch.7d0f35d71e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185105#discussion_r1285208120
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/atsi/default.nix b/pkgs/tools/misc/atsi/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "atsi";
> +  version = "0.0.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "queer";
> +    repo = pname;

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
