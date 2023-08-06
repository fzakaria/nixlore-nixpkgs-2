From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noseyparker: init at 0.11.0
Date: Sun, 06 Aug 2023 12:00:13 +0000
Message-ID: <209415.rc1285208252@nixpkgs.nixlore.dev>
In-Reply-To: <209415.patch.2d84baa90cb2@nixpkgs.nixlore.dev>
References: <209415@nixpkgs.nixlore.dev> <209415.patch.2d84baa90cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209415#discussion_r1285208252
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/noseyparker/default.nix b/pkgs/tools/security/noseyparker/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "noseyparker";
> +  version = "0.11.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "praetorian-inc";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
