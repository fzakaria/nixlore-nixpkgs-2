From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: unpin go 1.17
Date: Wed, 03 Aug 2022 12:33:56 +0000
Message-ID: <184919.rc936607548@nixpkgs.nixlore.dev>
In-Reply-To: <184919.rc936112408@nixpkgs.nixlore.dev>
References: <184919@nixpkgs.nixlore.dev> <184919.rc936112408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184919#discussion_r936607548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubectx/default.nix b/pkgs/development/tools/kubectx/default.nix
> @@ -11,7 +11,11 @@ buildGoModule rec {
>      sha256 = "sha256-WY0zFt76mvdzk/s2Rzqys8n+DVw6qg7V6Y8JncOUVCM=";
>    };
>  
> -  vendorSha256 = "sha256-4sQaqC0BOsDfWH3cHy2EMQNMq6qiAcbV+RwxCdcSxsg=";
> +  patches = [
> +    ./bump-golang-x-sys.patch

I did that but it won't apply because the go.mod changed otherwise since then in master https://github.com/ahmetb/kubectx/pull/360
