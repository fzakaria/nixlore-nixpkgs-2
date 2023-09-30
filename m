From: "catouc" <catouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-plugin-docs: init at v0.16.0
Date: Sat, 30 Sep 2023 11:27:57 +0000
Message-ID: <249387.rc1341947467@nixpkgs.nixlore.dev>
In-Reply-To: <249387.rc1338089778@nixpkgs.nixlore.dev>
References: <249387@nixpkgs.nixlore.dev> <249387.rc1338089778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249387#discussion_r1341947467
X-GitHub-Login: catouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/terraform-plugin-docs/default.nix b/pkgs/development/tools/misc/terraform-plugin-docs/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +    "-X main.commit=${src.rev}"
> +    "-linkmode external"
> +    "-extldflags '-static -L${musl}/lib'"
> +  ];

For now I feel that would be the route, with a future to figure out on if we can add glibc back for darwin support. Did push the change for the support :)
