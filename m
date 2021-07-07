From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects,easyeffects: 5.0.3 -> 6.0.0
Date: Wed, 07 Jul 2021 19:57:06 +0000
Message-ID: <129564.rc665666557@nixpkgs.nixlore.dev>
In-Reply-To: <129564.patch.be80d6208a60@nixpkgs.nixlore.dev>
References: <129564@nixpkgs.nixlore.dev> <129564.patch.be80d6208a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129564#discussion_r665666557
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19749,10 +19749,12 @@ in
> [...]
>  
> -  pulseeffects-pw = callPackage ../applications/audio/pulseeffects {
> -    boost = boost172;
> +  easyeffects = callPackage ../applications/audio/easyeffects {
> +    glibmm = glibmm_2_68;
>    };
>  
> +  pulseeffects-pw = lib.warn "pulseeffects-pw has been renamed to easyeffects." easyeffects; # Deprecated

This should be moved to `aliases.nix`. Also, I am not sure warnings are supported in top-level attributes (due to nix-env).
