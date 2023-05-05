From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utm: 4.1.6 -> 4.2.5
Date: Fri, 05 May 2023 16:04:02 +0000
Message-ID: <230132.rc1186265127@nixpkgs.nixlore.dev>
In-Reply-To: <230132.rc1186252084@nixpkgs.nixlore.dev>
References: <230132@nixpkgs.nixlore.dev> <230132.rc1186252084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230132#discussion_r1186265127
X-GitHub-Login: wegank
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

I don't think `list-git-tags` distinguishes between `4.2.3` and `4.2.4`, so that will be problematic.
