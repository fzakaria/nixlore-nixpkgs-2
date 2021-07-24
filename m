From: "obfusk" <obfusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apksigner: for apksigcopier, diffoscope, fdroidserver
Date: Sat, 24 Jul 2021 20:15:19 +0000
Message-ID: <131258.rc676040166@nixpkgs.nixlore.dev>
In-Reply-To: <131258.rc676035704@nixpkgs.nixlore.dev>
References: <131258@nixpkgs.nixlore.dev> <131258.rc676035704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131258#discussion_r676040166
X-GitHub-Login: obfusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1105,6 +1105,11 @@ in
>  
>    apksigcopier = callPackage ../development/tools/apksigcopier { };
>  
> +  apksigner = import ../development/tools/apksigner {
> +    inherit runCommand makeWrapper jre;

Thanks. but I had to revert that change again. it's not needed for `callPackage`, but it is for `import`.
