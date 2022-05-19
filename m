From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Thu, 19 May 2022 20:09:15 +0000
Message-ID: <135966.rc877498557@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r877498557
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/themes-and-plugins/default.nix b/pkgs/servers/web-apps/wordpress/themes-and-plugins/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +      else
> +        throw "fetchWordpress: invalid package type ${type}";
> +    }) {};
> +
> +  } // lib.mapAttrs (type: pkgs: lib.makeExtensible (_: lib.mapAttrs (pname: data: self.mkOfficialWordpressDerivation { type = lib.removeSuffix "s" type; inherit pname data; }) pkgs)) generatedJson;
> +
> +# This creates an extensible scope and immediately extends it with our custom
> +# package overrides.

Is this part required? If we want to keep it simple, it would be better to just include themes and plugins from the json files
