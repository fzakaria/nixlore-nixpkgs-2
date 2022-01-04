From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 20:05:54 +0000
Message-ID: <140669.rc778355577@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778355577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-nspawn/default.nix b/pkgs/tools/virtualization/nixos-nspawn/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      type == "regular" && ! (lib.hasSuffix "default.nix" path);
> +  };
> +
> +  buildInputs = [ python3 python3.pkgs.wrapPython ];
> +
> +  postPatch = ''
> +    sed -i -e '1,2d' ./nixos-nspawn.py
> +    sed -i -e '1s;^;#!${python3}/bin/python3;' ./nixos-nspawn.py

How about nixos-nspawn begins like this

```
#!/usr/bin/env nix-shell
#!nix-shell -i python3 -p "python3.withPackages(ps: with ps; [ rich ])"

#!/usr/bin/env python3
```

and we strip the first 3 lines? I think that is easier to understand than injecting the shebang. Took me a little while at least.

```suggestion
    # remove nix-shell shebang
    sed -i -e '1,3d' ./nixos-nspawn.py
```
