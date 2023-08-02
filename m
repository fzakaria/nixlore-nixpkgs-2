From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldendict-ng: init at 23.07.23
Date: Wed, 02 Aug 2023 16:45:46 +0000
Message-ID: <244752.rc1282177121@nixpkgs.nixlore.dev>
In-Reply-To: <244752.patch.4412cff10a28@nixpkgs.nixlore.dev>
References: <244752@nixpkgs.nixlore.dev> <244752.patch.4412cff10a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244752#discussion_r1282177121
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/goldendict-ng/default.nix b/pkgs/applications/misc/goldendict-ng/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "goldendict-ng";
> +  version = "23.07.23";
> +
> +  src = fetchFromGitHub {
> +    owner = "xiaoyifang";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
