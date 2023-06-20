From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystalline: init at 0.9.0
Date: Tue, 20 Jun 2023 15:31:39 +0000
Message-ID: <238775.rc1235447008@nixpkgs.nixlore.dev>
In-Reply-To: <238775.patch.6514705ef6c8@nixpkgs.nixlore.dev>
References: <238775@nixpkgs.nixlore.dev> <238775.patch.6514705ef6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238775#discussion_r1235447008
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

you should do and remove the rec:
```suggestion
    rev = "v${finalAttrs.version}";
```

for more information see: 
    History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
    Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
    Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
