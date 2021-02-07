From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.shell: uses default model
Date: Sun, 07 Feb 2021 16:49:12 +0000
Message-ID: <112284.rc571645292@nixpkgs.nixlore.dev>
In-Reply-To: <112284.rc571638942@nixpkgs.nixlore.dev>
References: <112284@nixpkgs.nixlore.dev> <112284.rc571638942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112284#discussion_r571645292
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/shell/default.nix b/pkgs/applications/networking/cluster/terraform-providers/shell/default.nix
> @@ -1,32 +0,0 @@
> [...]
> -
> -  doCheck = false;
> -
> -  subPackages = [ "." ];
> -
> -  # Terraform allows checking the provider versions, but this breaks
> -  # if the versions are not provided via file paths.
> -  postInstall = "mv $out/bin/${pname}{,_v${version}}";

It's not lost. It's done in [`teraform-providers/default.nix:L23`](https://github.com/NixOS/nixpkgs/blob/a9e03c40a1da210c17e3ea6f44a29e443c9d46ab/pkgs/applications/networking/cluster/terraform-providers/default.nix#L23).

The old `shell/default.nix` file replicates what's done in `default.nix`.

Btw, the historical reason why `shell/default.nix` is in its own file is that it used `buildGoModule`, which was not supported by [the "standard model"](https://github.com/NixOS/nixpkgs/blob/a9e03c40a1da210c17e3ea6f44a29e443c9d46ab/pkgs/applications/networking/cluster/terraform-providers/default.nix#L43) for quite a while.
