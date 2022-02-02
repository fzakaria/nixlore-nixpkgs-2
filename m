From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cert-manager-ctl: init 1.7.1
Date: Wed, 02 Feb 2022 01:30:19 +0000
Message-ID: <156599.rc797203413@nixpkgs.nixlore.dev>
In-Reply-To: <156599@nixpkgs.nixlore.dev>
References: <156599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156599#discussion_r797203413
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cert-manager-ctl/default.nix b/pkgs/applications/networking/cluster/cert-manager-ctl/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-xLjYfnvrfAhtXsQT6+IabAcI+cZozABB3refAbX8jrE=";
> +  runVend = true;
> +
> +  postPatch = ''
> +    substituteInPlace cmd/ctl/pkg/build/commands/commands.go \
> +      --replace 'var registerCompletion = "false"' 'var registerCompletion = "true"'

This looks like it can be set via `ldflags`.

https://github.com/jetstack/cert-manager/blob/ee8ec69fadff165afa96c2dd22264c16fdb7d065/make/cmctl.mk#L1
