From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 16:10:16 +0000
Message-ID: <212684.rc1088053606@nixpkgs.nixlore.dev>
In-Reply-To: <212684.rc1087631867@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.rc1087631867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088053606
X-GitHub-Login: pennae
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

nope. those are nix paths, so we have to expand them to copy them into the store (which creates a shell-safe path anyway, so no need to escape the expansions)
