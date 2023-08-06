From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wren: init at 0.4.0
Date: Sun, 06 Aug 2023 11:52:15 +0000
Message-ID: <189295.rc1285207112@nixpkgs.nixlore.dev>
In-Reply-To: <189295.patch.1da9c6cae96c@nixpkgs.nixlore.dev>
References: <189295@nixpkgs.nixlore.dev> <189295.patch.1da9c6cae96c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189295#discussion_r1285207112
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/wren/default.nix b/pkgs/development/compilers/wren/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "wren";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "wren-lang";
> +    repo = pname;

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
