From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.licenses: cleanup, consistency and redistributable attribute
Date: Mon, 09 Aug 2021 18:59:33 +0000
Message-ID: <130862.rc685445328@nixpkgs.nixlore.dev>
In-Reply-To: <130862.patch.5e2c05abc3df@nixpkgs.nixlore.dev>
References: <130862@nixpkgs.nixlore.dev> <130862.patch.5e2c05abc3df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130862#discussion_r685445328
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1,44 +1,56 @@
> [...]
> +    shortName = lname;
> +    free = true; # Most of our licenses are Free, explicitly declare unfree additions as such!
> +    deprecated = false;
> +  };
> +
> +  mkLicense = license: let
> +    applyDefaults = lic: defaultLicense // lic;
> +    applySpdx = lic:

This isn't a great variable name. How about just reuse `license` as it applies to the same variable? Otherwise we should find a way to differentiate them such as calling the former `licenseDesc` or something.
