From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-music-scripts: fix build
Date: Sat, 04 Jul 2020 16:39:38 +0000
Message-ID: <92275.rc449787202@nixpkgs.nixlore.dev>
In-Reply-To: <92275.patch.2e050546b86b@nixpkgs.nixlore.dev>
References: <92275@nixpkgs.nixlore.dev> <92275.patch.2e050546b86b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92275#discussion_r449787202
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/google-music-scripts/default.nix b/pkgs/tools/audio/google-music-scripts/default.nix
> @@ -1,19 +1,36 @@
> [...]
>  
> -with python3.pkgs;
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      loguru = super.loguru.overridePythonAttrs (oldAttrs: rec {
> +        version = "0.4.0";
> +        src = oldAttrs.src.override {

For some reason it never occurred to me that we could just do this instead of redifining all of `fetchPypi`.  Neat!
