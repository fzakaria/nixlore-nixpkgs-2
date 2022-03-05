From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 05 Mar 2022 18:43:46 +0000
Message-ID: <162624.rc820136101@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820136101
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      social-auth-app-django
> +      svgwrite
> +      tablib
> +      jsonschema
> +    ] ++ plugins;
> +  };
> +in
> +  pkgs.symlinkJoin rec {

Instead of a `symlinkJoin` please use `buildPythonApplication` with `format = "other"` and use `propagatedBuildInputs` like you normally would. Then expose the python path through passthru by calling `python3.pkgs.makePythonPath` on the `propgagatedBuildInputs`. That way you can treat it looks and feels more like a normal python application.

I think [paperless-ng](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/paperless-ng/default.nix) is a good example on how to package a Django application.
