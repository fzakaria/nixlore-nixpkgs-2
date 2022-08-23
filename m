From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Tue, 23 Aug 2022 18:50:19 +0000
Message-ID: <161278.rc952997965@nixpkgs.nixlore.dev>
In-Reply-To: <161278.rc952971964@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.rc952971964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r952997965
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      # empty files to mount over with host's version
> +      touch $out/etc/resolv.conf $out/etc/machine-id
> +
> +      # required for portable services
> +      cp ${os-release} $out/etc/os-release
> +
> +      # units **must** be copied to /etc/systemd/system/
> +      ${lib.forEach units (u: "cp ${u} $out/etc/systemd/system/${u.name};")}

so (I wish there were type annotations in Nix 🙂) `units` is expected to be a list of derivations. The derivation has a name attribute, but when used as ${u} in a shell/string context, it will evaluate to the actual path in the nix store.

```
nix-repl> wallabag-service = pkgs.substituteAll { name = "wallabag.service"; src = ./template; world = "test"; }

nix-repl> wallabag-service
«derivation /nix/store/4wrl4jsl5li29sk9bry96f7s14imcg25-wallabag.service.drv»

nix-repl> wallabag-service.name
"wallabag.service"

nix-repl> "${wallabag-service}" 
"/nix/store/0674kr7idpjqb89maja8f6vlgzfxcjpv-wallabag.service"

nix-repl> "${wallabag-service.name}"
"wallabag.service"
```
