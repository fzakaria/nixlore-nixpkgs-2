From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Mon, 24 Jul 2023 01:45:32 +0000
Message-ID: <244907.rc1271642891@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271642891
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-loader-options.nix b/nixos/lib/make-loader-options.nix
> @@ -0,0 +1,38 @@
> [...]
> +/* Build a bootloader set of options */
> +let
> +  inherit (lib) mkOption types mdDoc;
> +
> +  commonOptions = {
> +      id = mkOption {
> +        type = types.str;
> +        description = mdDoc "Identifier of this external bootloader for metadata";

This one should be internal too, as it is useless for end-users.
