From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_17: remove
Date: Tue, 25 Oct 2022 08:14:25 +0000
Message-ID: <185756.rc1004149490@nixpkgs.nixlore.dev>
In-Reply-To: <185756.patch.134d3cf7f827@nixpkgs.nixlore.dev>
References: <185756@nixpkgs.nixlore.dev> <185756.patch.134d3cf7f827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185756#discussion_r1004149490
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kfctl/default.nix b/pkgs/applications/networking/cluster/kfctl/default.nix
> @@ -28,5 +30,6 @@ buildGoModule rec {
>      homepage = "https://github.com/kubeflow/kfctl";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ mvnetbiz ];
> +    broken = stdenv.isDarwin; # build fails with go > 1.17

I think `badPlatforms` is the preferred way to mark a package broken like this.
