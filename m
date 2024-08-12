From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Mon, 12 Aug 2024 23:14:50 +0000
Message-ID: <163583.rc1714463087@nixpkgs.nixlore.dev>
In-Reply-To: <163583.r2234156046@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.r2234156046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r1714463087
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/haxe/override_haxe_lib_from_hmm.nix b/pkgs/build-support/haxe/override_haxe_lib_from_hmm.nix
> @@ -0,0 +1,103 @@
> [...]
> +  hmm = if hmm_attrset != null then hmm_attrset else (builtins.fromJSON (builtins.readFile hmm_file));
> +  hashes =
> +    if hashes_attrset != null then
> +      hashes_attrset
> +    else
> +      (builtins.fromJSON (builtins.readFile hashes_file));
> +
> +  index_override = builtins.listToAttrs (

```suggestion
  index_override = lib.listToAttrs (
```

In general, in nixpkgs, we prefer to import from `lib` over builtins. That enables us to support the widest array of Nix versions (including ones in which a specific builtin doesn't exist.)

In this case, it doesn't matter: listToAttrs is very longstanding.
