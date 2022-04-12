From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflared: 2022.4.0 -> 2022.4.1 + fix tests for linux
Date: Tue, 12 Apr 2022 14:45:32 +0000
Message-ID: <167419.rc848525560@nixpkgs.nixlore.dev>
In-Reply-To: <167419.rc848519801@nixpkgs.nixlore.dev>
References: <167419@nixpkgs.nixlore.dev> <167419.rc848519801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167419#discussion_r848525560
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
> @@ -13,10 +13,21 @@ buildGoModule rec {
> [...]
> -
>    ldflags = [ "-X main.Version=${version}" ];
>  
> +  preCheck = ''
> +    # Workaround for: sshgen_test.go:74:
> +    #   mkdir /homeless-shelter/.cloudflared: no such file or directory
> +
> +    export HOME=".";

Done
