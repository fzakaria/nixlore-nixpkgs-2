From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 13:45:34 +0000
Message-ID: <188272.rc958503530@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc958489884@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc958489884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958503530
X-GitHub-Login: 06kellyjac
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

this behavior is the same as the existing buildGoModule behavior

I guess if we're hoping to fix some of the other existing pain points we could look through for strings that mention "ldflags" or "tags" which while it could have false positives it should show up a lot less frequently
not sure how the performance would be but I think we can assume there would be a string less than 200 characters or an array of strings less than 30 items in length
