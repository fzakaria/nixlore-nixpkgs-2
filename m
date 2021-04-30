From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-vault: add wrapper and simple install check
Date: Fri, 30 Apr 2021 10:22:29 +0000
Message-ID: <121155.rc623773680@nixpkgs.nixlore.dev>
In-Reply-To: <121155.rc623505859@nixpkgs.nixlore.dev>
References: <121155@nixpkgs.nixlore.dev> <121155.rc623505859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121155#discussion_r623773680
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-vault/default.nix b/pkgs/tools/admin/aws-vault/default.nix
> @@ -32,6 +39,12 @@ buildGoModule rec {
>      -X main.Version=v${version}
>    '';
>  
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''

Even though I see a use case for proper tests, this PR is not covering those. This is just a simple install check. I can also remove if you think this is not the best place for it.
