From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Tue, 21 Mar 2023 23:45:27 +0000
Message-ID: <222155.rc1144093936@nixpkgs.nixlore.dev>
In-Reply-To: <222155.patch.2613e69a8342@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev> <222155.patch.2613e69a8342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#discussion_r1144093936
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flakeModule.nix b/flakeModule.nix
> @@ -0,0 +1,51 @@
> [...]
> +        logWarning =
> +          if builtins.length defs > 1
> +          then builtins.trace "WARNING[nixpkgs.flakeModule]: Multiple overlays are applied in arbitrary order." null
> +          else null;
> +        overlays =
> +          map (x: x.value)
> +            (builtins.seq
> +              logWarning

You could use `lib.warnIf` to replace the `seq` + `if` combination.
