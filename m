From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Mon, 26 Oct 2020 17:38:43 +0000
Message-ID: <101127.rc512148371@nixpkgs.nixlore.dev>
In-Reply-To: <101127.patch.66071448860f@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.patch.66071448860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r512148371
X-GitHub-Login: roberth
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

 - If only `editorCommand` is set, `nano` will still be put on `PATH`.
 - The `editorCommand` example doesn't work without adding `gvim` to `PATH`.

Perhaps instead of `editorCommand` we could have `editorArguments`.
This doesn't preclude changing the executable, which can be done via `nano // { editorCommand = "rnano"; }` and still needs to be documented, but at least the relation between the `editor` and `editorArguments` options is clear at a glance.
