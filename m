From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/_1password: init
Date: Mon, 28 Mar 2022 22:29:56 +0000
Message-ID: <165806.rc836904208@nixpkgs.nixlore.dev>
In-Reply-To: <165806.patch.d1ac88811f02@nixpkgs.nixlore.dev>
References: <165806@nixpkgs.nixlore.dev> <165806.patch.d1ac88811f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165806#discussion_r836904208
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/_1password.nix b/nixos/modules/programs/_1password.nix
> @@ -0,0 +1,46 @@
> [...]
> +in {
> +  options = {
> +    programs._1password = {
> +      enable = mkEnableOption "The 1Password CLI tool with biometric unlock and integration with the 1Password GUI.";
> +
> +      groupId = mkOption {
> +        type = types.int;
> +        example = literalExpression "5001";

I'm not super familiar with how these tools work, but is there a reason this needs a distinct group from the one created by `1password-gui`? Though I'm not sure if there is a nice way to ensure its consistent between the two modules, other than maybe turning this into a single module that optionally enables cli/browser integration/both?
