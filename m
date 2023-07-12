From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irrd: init at 4.2.6
Date: Wed, 12 Jul 2023 00:34:07 +0000
Message-ID: <210565.rc1260424431@nixpkgs.nixlore.dev>
In-Reply-To: <210565.patch.eb182be87243@nixpkgs.nixlore.dev>
References: <210565@nixpkgs.nixlore.dev> <210565.patch.eb182be87243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210565#discussion_r1260424431
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irrd/default.nix b/pkgs/servers/irrd/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +        irrd = super.irrd.overridePythonAttrs (old: {
> +          prePatch = ''
> +            sed -i '/wheel/d' setup.py
> +          '';
> +
> +          meta = old.meta // {
> +            description = "Internet Routing Registry daemon version 4 is an IRR database server, processing IRR objects in the RPSL format.";

```suggestion
            description = "Internet Routing Registry database server, processing IRR objects in the RPSL format";
```
Please read the contributing guidelines.
