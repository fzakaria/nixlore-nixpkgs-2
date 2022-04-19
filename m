From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 19 Apr 2022 20:38:36 +0000
Message-ID: <158486.rc853466919@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r853466919
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +    src = fetchurl {
> +      url = "https://github.com/hpcng/singularity/releases/download/v${version}/singularity-${version}.tar.gz";
> +      sha256 = "sha256-u1o7dnCsnHpLPOWyyfPWtb5g4hsI0zjJ39q7eyqZ9Sg=";
> +    };
> +  }).overrideAttrs (oldAttrs: {
> +    meta = oldAttrs.meta // (with lib; {
> +      description = oldAttrs.meta.description + " (leagacy version before renaming)";

I don't know why  `meta.description` needs to be modified, but if it needs to be: perhaps you could instead use `optionalString (projectName == "singularity")` in `template.nix`. It might turn out cleaner than `overrideAttrs` 🤔
