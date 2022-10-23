From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpki-client: init at 8.0
Date: Sun, 23 Oct 2022 23:22:28 +0000
Message-ID: <197445.rc1002788986@nixpkgs.nixlore.dev>
In-Reply-To: <197445.patch.03e9f77a167a@nixpkgs.nixlore.dev>
References: <197445@nixpkgs.nixlore.dev> <197445.patch.03e9f77a167a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197445#discussion_r1002788986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rpki-arin-tal/default.nix b/pkgs/tools/networking/rpki-arin-tal/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-T2weRW/lq0aL6sFJXlfZmh7uqk2fnjRRnq9YhXwhr0g=";
> +  };
> +
> +  builder = writeScript "builder.sh" ''
> +    source $stdenv/setup
> +    mkdir -p $out
> +    cp $src $out/arin.tal
> +  '';

```suggestion
```
Using builder in normal packages is not allowed. Please use the standard phases.
