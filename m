From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftctl: init at 0.15.0
Date: Fri, 22 Oct 2021 02:00:21 +0000
Message-ID: <138494.rc734178584@nixpkgs.nixlore.dev>
In-Reply-To: <138494.rc733917144@nixpkgs.nixlore.dev>
References: <138494@nixpkgs.nixlore.dev> <138494.rc733917144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138494#discussion_r734178584
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/driftctl/default.nix b/pkgs/applications/networking/cluster/driftctl/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +                  /pkg/alerter             \
> +                  /pkg/remote              \
> +                  /pkg/middlewares         \
> +                  /pkg/cmd/scan/output     \
> +                  /pkg/iac/terraform/state \
> +                  /pkg/iac/supplier ; do
> +      mkdir -p ./source/$prefix/github.com/cloudskiff
> +      ln -sf $PWD/source ./source/$prefix/github.com/cloudskiff/driftctl

Nope, this is wrong. First argument to ln must be absolute path.
