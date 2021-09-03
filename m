From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add dry activation for users/groups
Date: Fri, 03 Sep 2021 15:50:30 +0000
Message-ID: <136605.rc702004130@nixpkgs.nixlore.dev>
In-Reply-To: <136605.patch.315673040200@nixpkgs.nixlore.dev>
References: <136605@nixpkgs.nixlore.dev> <136605.patch.315673040200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136605#discussion_r702004130
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -115,6 +115,49 @@ in
> [...]
> +        configuration changes.  Since this is run in dry-activate mode,
> +        it's important that they don't modify anything about the system.
> +      '';
> +
> +      type = types.attrsOf scriptType;
> +
> +      apply = set: {
> +        script = out:

in the original `system.activationScripts` this function could be moved out and take the also a `set` parameter.
Then this function could be applied twice for `script` and `dryScript`, where the latter one would receive the filtered set.
