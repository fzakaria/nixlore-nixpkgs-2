From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-plugin-docs: init at v0.16.0
Date: Wed, 16 Aug 2023 16:44:37 +0000
Message-ID: <249387.rc1296179222@nixpkgs.nixlore.dev>
In-Reply-To: <249387.patch.a8436f92f335@nixpkgs.nixlore.dev>
References: <249387@nixpkgs.nixlore.dev> <249387.patch.a8436f92f335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249387#discussion_r1296179222
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/terraform-plugin-docs/default.nix b/pkgs/development/tools/misc/terraform-plugin-docs/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = "terraform-plugin-docs";
> +    rev = "v${version}";
> +    sha256 = "1nwvi3nb4hxpa8pz0zm41yp7skvfafrl313n6zplr0lcs7my5xp6";
> +  };
> +
> +  subPackages = [ "cmd/tfplugindocs" ];
> +  vendorSha256 = "AjW6BokLVDkIWXToJ7wNq/g19xKTAfpQ/gVlKCV5qw0=";
> +

What do you think about passing the version number in the ldlfags:

```nix
  ldflags = [ "-s" "-w" "-X main.version=${version}" "-X main.commit=${src.rev}" ];
```

so that tfplugindocs returns the correct version number:

```console
$ tfplugindocs --version
tfplugindocs Version 0.16.0 from commit v0.16.0
```

instead of:

```console
$ tfplugindocs --version
tfplugindocs Version dev
````

?
