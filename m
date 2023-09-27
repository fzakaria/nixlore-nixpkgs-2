From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-plugin-docs: init at v0.16.0
Date: Wed, 27 Sep 2023 06:02:15 +0000
Message-ID: <249387.rc1338081348@nixpkgs.nixlore.dev>
In-Reply-To: <249387.patch.a8436f92f335@nixpkgs.nixlore.dev>
References: <249387@nixpkgs.nixlore.dev> <249387.patch.a8436f92f335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249387#discussion_r1338081348
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/terraform-plugin-docs/default.nix b/pkgs/development/tools/misc/terraform-plugin-docs/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/tfplugindocs --prefix PATH : ${lib.makeBinPath [ terraform go ]}
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/hashicorp/terraform-plugin-docs";
> +    description = "Generate and validate Terraform plugin/provider documentation.";
> +    maintainers = with maintainers; [ catouc ];

```suggestion
    maintainers = with maintainers; [ catouc ];
    platforms = platforms.linux ++ platforms.darwin;
```

You can also enable darwin support for this package if you want.
Looks like terraform-plugin-docs upstream supports darwin.

https://github.com/hashicorp/terraform-plugin-docs/blob/main/.goreleaser.yml#L14
