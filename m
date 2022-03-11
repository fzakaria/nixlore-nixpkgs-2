From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pip-audit: init at 2.0.0
Date: Fri, 11 Mar 2022 16:52:51 +0000
Message-ID: <163588.rc824898208@nixpkgs.nixlore.dev>
In-Reply-To: <163588.patch.1d17d14cb72c@nixpkgs.nixlore.dev>
References: <163588@nixpkgs.nixlore.dev> <163588.patch.1d17d14cb72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163588#discussion_r824898208
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pip-audit/default.nix b/pkgs/development/tools/pip-audit/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +
> +      # ansible doesn't support resolvelib > 0.6.0 and can't have an override
> +      resolvelib = super.resolvelib.overridePythonAttrs (oldAttrs: rec {
> +        version = "0.8.1";
> +        src = fetchFromGitHub {

why not fetchPypi?
