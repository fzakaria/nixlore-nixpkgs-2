From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irrd: init at 4.2.6
Date: Wed, 12 Jul 2023 00:38:27 +0000
Message-ID: <210565.rc1260426551@nixpkgs.nixlore.dev>
In-Reply-To: <210565.patch.eb182be87243@nixpkgs.nixlore.dev>
References: <210565@nixpkgs.nixlore.dev> <210565.patch.eb182be87243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210565#discussion_r1260426551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irrd/default.nix b/pkgs/servers/irrd/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    projectDir = ./.;
> +    overrides = [
> +      poetry2nix.defaultPoetryOverrides
> +      (import ./poetry-git-overlay.nix { inherit pkgs; })
> +      (self: super: {
> +
> +        irrd = super.irrd.overridePythonAttrs (old: {
> +          prePatch = ''

This should be postPatch otherwise patches might not apply
