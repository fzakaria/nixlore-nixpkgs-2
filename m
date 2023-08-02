From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-sddm-corners: init at unstable-2023-02-17
Date: Wed, 02 Aug 2023 17:10:19 +0000
Message-ID: <246809.rc1282201180@nixpkgs.nixlore.dev>
In-Reply-To: <246809.patch.bc706c03a53c@nixpkgs.nixlore.dev>
References: <246809@nixpkgs.nixlore.dev> <246809.patch.bc706c03a53c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246809#discussion_r1282201180
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-sddm-corners/default.nix b/pkgs/data/themes/catppuccin-sddm-corners/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs:
> +{
> +  pname = "catppuccin-sddm-corners";
> +  version = "unstable-2023-02-17";
> +
> +  src = fetchFromGitHub {
> +    owner = "khaneliman";
> +    repo = "${finalAttrs.pname}";

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
