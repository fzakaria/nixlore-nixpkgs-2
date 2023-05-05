From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utm: 4.1.6 -> 4.2.5
Date: Fri, 05 May 2023 15:50:15 +0000
Message-ID: <230132.rc1186252084@nixpkgs.nixlore.dev>
In-Reply-To: <230132.patch.6177f779a476@nixpkgs.nixlore.dev>
References: <230132@nixpkgs.nixlore.dev> <230132.patch.6177f779a476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230132#discussion_r1186252084
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/utm/default.nix b/pkgs/os-specific/darwin/utm/default.nix
> @@ -33,6 +34,11 @@ stdenvNoCC.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    url = "https://github.com/utmapp/UTM.git";
> +    rev-prefix = "v";
> +  };
> +

My concern with using the `gitUpdater` directly is that UTM tends to push tags for minor releases that are then marked as "pre-release"; i.e. `4.2.4` was the first stable `4.2.x` release: https://github.com/utmapp/UTM/releases

I'm not familiar with how the updater script is actually triggered by r-ryantm; repology distinguishes between stable/pre-release tags already so maybe this isn't an issue?
