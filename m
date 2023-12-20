From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Wed, 20 Dec 2023 17:35:33 +0000
Message-ID: <251687.rc1433002930@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1433002930
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/cryptpad/default.nix b/pkgs/servers/web-apps/cryptpad/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "cryptpad";
> +  version = "5.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "cryptpad";
> +    repo = pname;

Please don't use this, use a string literal for this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
