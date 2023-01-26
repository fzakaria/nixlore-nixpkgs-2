From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 10:02:00 +0000
Message-ID: <212684.rc1087631867@nixpkgs.nixlore.dev>
In-Reply-To: <212684.patch.0a6e6cf7e698@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.patch.0a6e6cf7e698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1087631867
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -68,12 +68,15 @@ let
> [...]
> +    nativeBuildInputs = [ pkgs.nixos-render-docs ];
> +  } ''
> +    nixos-render-docs manual docbook \
> +      --manpage-urls ${pkgs.path + "/doc/manpage-urls.json"} \
> +      "$out" \
> +      --section \
> +        --section-id modules \
> +        --chapters ${lib.concatMapStrings (p: "${p.value} ") config.meta.doc}

```suggestion
        --chapters ${lib.escapeShellArgs (map (p: p.value) config.meta.doc)}
```
