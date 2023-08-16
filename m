From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-plugin-docs: init at v0.16.0
Date: Wed, 16 Aug 2023 16:41:42 +0000
Message-ID: <249387.rc1296176276@nixpkgs.nixlore.dev>
In-Reply-To: <249387.patch.a8436f92f335@nixpkgs.nixlore.dev>
References: <249387@nixpkgs.nixlore.dev> <249387.patch.a8436f92f335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249387#discussion_r1296176276
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/terraform-plugin-docs/default.nix b/pkgs/development/tools/misc/terraform-plugin-docs/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "hashicorp";
> +    repo = "terraform-plugin-docs";
> +    rev = "v${version}";
> +    sha256 = "1nwvi3nb4hxpa8pz0zm41yp7skvfafrl313n6zplr0lcs7my5xp6";
> +  };
> +
> +  subPackages = [ "cmd/tfplugindocs" ];
> +  vendorSha256 = "AjW6BokLVDkIWXToJ7wNq/g19xKTAfpQ/gVlKCV5qw0=";

```suggestion
    hash = "sha256-5vbi69GMgkzvN3aEQbNTbk99rg+kfvAvUrdDsuyIm9s=";
  };

  subPackages = [ "cmd/tfplugindocs" ];
  vendorHash = "sha256-AjW6BokLVDkIWXToJ7wNq/g19xKTAfpQ/gVlKCV5qw0=";
```

I'm not sure, but I think `sha256` / `vendorSha256` are deprecated in favor of `hash` / `vendorHash`.
