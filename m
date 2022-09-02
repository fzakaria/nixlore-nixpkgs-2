From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Fri, 02 Sep 2022 04:24:36 +0000
Message-ID: <188272.rc961275946@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc958489884@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc958489884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r961275946
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/gomod2nix/default.nix b/pkgs/build-support/go/gomod2nix/default.nix
> @@ -0,0 +1,431 @@
> [...]
> +        inherit go modulesStruct defaultPackage goMod pwd;
> +      };
> +
> +      pname = attrs.pname or (baseNameOf defaultPackage);
> +
> +    in
> +    warnIf (buildFlags != "" || buildFlagsArray != "")
> +      "Use the `ldflags` and/or `tags` attributes instead of `buildFlags`/`buildFlagsArray`"

Since this is based on the existing `buildGoModule` code I think it's fine.
