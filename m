From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Mon, 18 Oct 2021 19:01:19 +0000
Message-ID: <140792.rc731229965@nixpkgs.nixlore.dev>
In-Reply-To: <140792.patch.5a6520a45abe@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.patch.5a6520a45abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r731229965
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -465,6 +465,82 @@ rec {
> [...]
> +        lib.mapAttrs'
> +          (name: value:
> +            {
> +              inherit value;
> +              name = lib.head (builtins.match "${builtins.storeDir}/[${nixHashChars}]+-(.*)\.drv" name);
> +            })
> +          derivations;
> +      # All outputs != "out"

```suggestion
      # The syntax of output paths is different between outputs named "out" and other, explicitly named ones.
      # Specifically because `-out` isn't suffixed to the path, it isn't easily distinguished from a named output path,
      # So we use `namedOutputPaths` to remove false matches from `outputPaths`.
```

This is what I inferred to be the reason for this code to exist.
The pseudocode comment was confusing to me.
