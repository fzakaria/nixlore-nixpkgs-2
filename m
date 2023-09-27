From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-plugin-docs: init at v0.16.0
Date: Wed, 27 Sep 2023 06:14:25 +0000
Message-ID: <249387.rc1338089778@nixpkgs.nixlore.dev>
In-Reply-To: <249387.patch.a8436f92f335@nixpkgs.nixlore.dev>
References: <249387@nixpkgs.nixlore.dev> <249387.patch.a8436f92f335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249387#discussion_r1338089778
X-GitHub-Login: anthonyroussel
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

Why did you add musl in nativeBuildInputs and ldflags?
