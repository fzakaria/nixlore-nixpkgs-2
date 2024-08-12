From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Mon, 12 Aug 2024 23:21:11 +0000
Message-ID: <163583.rc1714466737@nixpkgs.nixlore.dev>
In-Reply-To: <163583.r2234156046@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.r2234156046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r1714466737
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/haxe/override_haxe_lib_from_hmm.nix b/pkgs/build-support/haxe/override_haxe_lib_from_hmm.nix
> @@ -0,0 +1,103 @@
> [...]
> +      overrided_src_and_input = overrided_src_but_no_build_override.overrideAttrs (old: {
> +        buildInputs = override_haxe_dependancies (old.buildInputs or [ ]);
> +        propagatedBuildInputs = override_haxe_dependancies (old.propagatedBuildInputs or [ ]);
> +      });
> +    in
> +    overrided_src_and_input;
> +
> +  overrided_packages = builtins.listToAttrs (

```suggestion
  overridden_packages = builtins.listToAttrs (
```
