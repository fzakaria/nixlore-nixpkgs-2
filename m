From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Thu, 06 Oct 2022 23:19:36 +0000
Message-ID: <192548.rc989552328@nixpkgs.nixlore.dev>
In-Reply-To: <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r989552328
X-GitHub-Login: fingolfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -61,13 +63,23 @@ in
> [...]
> -    sha256 = "sha256-ZjXF2n2CdV+DOUhrnKwzdm9YcS8pfoI0+6QIGJAuowQ=";
> +    sha256 = "sha256-YAXQwDFv6IA9hGgfML5k6s6DqVQvl19cs97frdQ5GEk=";
>    };
>  
> +  postPatch = ''
> +    # https://github.com/gap-system/gap/issues/5015
> +    # TODO: remove after updating
> +    sed -i 's|body = fail|body = false|' pkg/atlasrep/gap/access.gi

This should not be necessary with 4.12.1, to be released during the GAP Days (October 17-21)
