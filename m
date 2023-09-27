From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-plugin-docs: init at v0.16.0
Date: Wed, 27 Sep 2023 05:57:44 +0000
Message-ID: <249387.rc1338078295@nixpkgs.nixlore.dev>
In-Reply-To: <249387.patch.a8436f92f335@nixpkgs.nixlore.dev>
References: <249387@nixpkgs.nixlore.dev> <249387.patch.a8436f92f335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249387#discussion_r1338078295
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/terraform-plugin-docs/default.nix b/pkgs/development/tools/misc/terraform-plugin-docs/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/tfplugindocs --prefix PATH : ${lib.makeBinPath [ terraform go ]}
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/hashicorp/terraform-plugin-docs";

```suggestion
    changelog = "https://github.com/hashicorp/terraform-plugin-docs/releases/tag/v${version}";
    homepage = "https://github.com/hashicorp/terraform-plugin-docs";
```

You can also add meta.changelog to see the changelog link with the PR of the nixpkgs-update bot.
