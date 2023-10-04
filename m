From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Wed, 04 Oct 2023 14:01:21 +0000
Message-ID: <250792.rc1345851098@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1342639955@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1342639955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1345851098
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +                  _A list of key names is available in <https://github.com/htrefil/rkvm/blob/master/switch-keys.md>._
> +                '';
> +              };
> +
> +              certificate = mkOption {
> +                type = types.path;
> +                default = "/etc/rkvm/certificate.pem";

But it's not service state that's managed autonomously? Like we aren't running `rkvm-certificate-gen` for the user, it's something that's up to them to manage. 

Maybe we _should_ autogenerate a pair if it's missing.
