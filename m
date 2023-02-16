From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden.webvault: build from source
Date: Thu, 16 Feb 2023 18:35:43 +0000
Message-ID: <216583.rc1108879316@nixpkgs.nixlore.dev>
In-Reply-To: <216583.rc1108867179@nixpkgs.nixlore.dev>
References: <216583@nixpkgs.nixlore.dev> <216583.rc1108867179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216583#discussion_r1108879316
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vaultwarden/webvault.nix b/pkgs/tools/security/vaultwarden/webvault.nix
> @@ -1,19 +1,63 @@
> [...]
> -    cd $out/share/vaultwarden/
> -    tar xf $src
> -    mv web-vault vault
> +  npmDepsHash = "sha256-cElToZplSYWfSxi2wfFehVvk0SHbLXC8zeRWG9z9hbk=";
> +
> +  postPatch = ''
> +    cp ${bw_web_builds}/scripts/apply_patches.sh .
> +    substituteInPlace apply_patches.sh \

True, I'll do that.
It would have been even nicer to put it in `nativeBuildInputs` but that isn't honored by `npmFetchDeps`.
