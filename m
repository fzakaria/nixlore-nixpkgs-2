From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] put all option docs build flavors on equal footing
Date: Mon, 06 Dec 2021 00:55:53 +0000
Message-ID: <147265.rc762644748@nixpkgs.nixlore.dev>
In-Reply-To: <147265.patch.027f7e1b7f45@nixpkgs.nixlore.dev>
References: <147265@nixpkgs.nixlore.dev> <147265.patch.027f7e1b7f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147265#discussion_r762644748
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -176,7 +112,18 @@ in {
> [...]
> +  # The actual generation of the xml file is done in nix purely for the convenience
> +  # of not having to generate the xml some other way
> +  optionsXML = pkgs.runCommand "options.xml" {} ''
> +    ${pkgs.nix}/bin/nix-instantiate \
> +      --store dummy:// \
> +      --eval --xml --strict ${./optionsJSONtoXML.nix} \
> +      --argstr file ${optionsJSON}/share/doc/nixos/options.json \
> +      >$out

```suggestion
      > $out
```

Space like the other instance. While at it, maybe we should quote these too.
