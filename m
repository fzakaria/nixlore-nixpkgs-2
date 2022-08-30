From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 13:34:10 +0000
Message-ID: <188272.rc958489884@nixpkgs.nixlore.dev>
In-Reply-To: <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958489884
X-GitHub-Login: SuperSandro2000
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

I don't think we can use warn here. Some [packages](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/traefik/default.nix#L25) must use buildFlagsArray because they pass bash variables to ldflags and then if I remember correctly ofborg would fail.
