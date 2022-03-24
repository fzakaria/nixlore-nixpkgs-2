From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/1password-gui: init at 8.6.0
Date: Thu, 24 Mar 2022 14:12:55 +0000
Message-ID: <165479.rc834353551@nixpkgs.nixlore.dev>
In-Reply-To: <165479.rc833753256@nixpkgs.nixlore.dev>
References: <165479@nixpkgs.nixlore.dev> <165479.rc833753256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165479#discussion_r834353551
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
> @@ -0,0 +1,69 @@
> [...]
> +in {
> +  options = {
> +    programs._1password-gui = {
> +      enable = mkEnableOption "The 1Password Desktop application with browser integration";
> +
> +      groupId = mkOption {
> +        type = types.int;
> +        example = literalExpression "5000";

Unfortunately, we cannot. Hard-coding a group like that requires that we register the groupid in `ids.nix`. `ids.nix` says that we should never register a groupID greater than 399, but 1Password requires a group ID greater than 1000. So, this was the compromise I could come up with.
