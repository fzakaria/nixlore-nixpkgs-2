From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-plugin-docs: init at v0.16.0
Date: Fri, 29 Sep 2023 20:47:56 +0000
Message-ID: <249387.rc1341779807@nixpkgs.nixlore.dev>
In-Reply-To: <249387.rc1338089778@nixpkgs.nixlore.dev>
References: <249387@nixpkgs.nixlore.dev> <249387.rc1338089778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249387#discussion_r1341779807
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

@catouc Hello. Thanks for the explanation!

Using musl breaks darwin support, so I think you can rollback the `platforms` line (L44) to:

```nix
    platforms = platforms.linux;
```

What do you think?
