From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Sat, 22 May 2021 11:09:12 +0000
Message-ID: <123986.rc637390011@nixpkgs.nixlore.dev>
In-Reply-To: <123986.r666173401@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.r666173401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r637390011
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mparser-pcre/default.nix b/pkgs/development/ocaml-modules/mparser-pcre/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  meta = {
> +    description = "PCRE-based regular expressions";
> +    license = lib.licenses.lgpl21Plus;
> +    homepage = "https://github.com/murmour/mparser";
> +    maintainers = [ lib.maintainers.vbgl ];
> +    inherit (ocaml.meta) platforms;
> +  };

Simplify by taking a view values from `mparser`:

```suggestion
  meta = mparser.meta // {
    description = "PCRE-based regular expressions";
  };
```
