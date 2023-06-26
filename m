From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystalline: init at 0.9.0
Date: Mon, 26 Jun 2023 20:59:14 +0000
Message-ID: <238775.rc1242761938@nixpkgs.nixlore.dev>
In-Reply-To: <238775.rc1235447008@nixpkgs.nixlore.dev>
References: <238775@nixpkgs.nixlore.dev> <238775.rc1235447008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238775#discussion_r1242761938
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/crystalline/default.nix b/pkgs/development/tools/language-servers/crystalline/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +crystal.buildCrystalPackage rec {
> +  pname = "crystalline";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "elbywan";
> +    repo = "crystalline";
> +    rev = "v${version}";

Oh `finalAttrs` probably isn't implemented in `buildCrystalPackage` my mistake.  Using the let binding is fine, you can also go back to `rec` then it's fine for me either way. Sorry :see_no_evil:
