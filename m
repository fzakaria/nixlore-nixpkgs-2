From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Mon, 17 Oct 2022 06:01:44 +0000
Message-ID: <195416.rc996640635@nixpkgs.nixlore.dev>
In-Reply-To: <195416.patch.ab635cba7681@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev> <195416.patch.ab635cba7681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#discussion_r996640635
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -53,31 +69,98 @@ in stdenv.mkDerivation rec {
> [...]
> +        };
> +      };
> +
> +      ```
> +      Finally, you need to override this package, setting `withGeoclue` or `withGpsd` to true, respectively.
> +      (It is also possible to enable and configure both.)
> +      To override the package, in your `environment.systemPackages`, list your mepo package of choice as
> +      `(mepo.override {withGpsd = true; withGeoclue = true;}`. (only enable what you actually have set up).

I suggest making this a bit more concise (I figure you wrote it while sleep-deprived):

```suggestion
      ```
      Finally, you need to override this package, setting `withGeoclue`
      and/or `withGpsd` to true, respectively, e.g. list your mepo package
      of choice as `(mepo.override { withGpsd = true; withGeoclue = true; })`.
```

Note that the overridden declaration also works with nix-shell.
