From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Mon, 26 Oct 2020 17:44:08 +0000
Message-ID: <101127.rc512152033@nixpkgs.nixlore.dev>
In-Reply-To: <101127.rc512148371@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.rc512148371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r512152033
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/defaults.nix b/nixos/modules/config/defaults.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +    editorCommand = mkOption {
> +      type = types.str;
> +      default = cfg.editor.editorCommand;
> +      defaultText = literalExample "config.users.defaults.editor.editorCommand";
> +      example = "gvim";
> +      description = "The command to set $EDITOR to.";
> +    };

This is a good point, and I feel it's somewhat unclean how `<thing>` and `<thing>Command` are not tied together in the module options; using the merge operator like that is potentially more clean. I like it!
