From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espup: init at 0.4.1
Date: Mon, 31 Jul 2023 09:47:08 +0000
Message-ID: <246087.rc1279059003@nixpkgs.nixlore.dev>
In-Reply-To: <246087.patch.79e370f220bf@nixpkgs.nixlore.dev>
References: <246087@nixpkgs.nixlore.dev> <246087.patch.79e370f220bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246087#discussion_r1279059003
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/espup/default.nix b/pkgs/development/tools/espup/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "espup";
> +  version = "0.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "esp-rs";
> +    repo = pname;

Change this to `repo = "espup";`

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
