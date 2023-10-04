From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Wed, 04 Oct 2023 14:52:54 +0000
Message-ID: <250792.rc1345938589@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1342639955@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1342639955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1345938589
X-GitHub-Login: h7x4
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

I'll have a look to see if I can find the details.

As for autogenerating, I think it might bring a bit of extra complexity. The certificates requires you to specify the ip address (or a list of them) that the server will listen on, and that doesn't seem to go hand in hand with the `0.0.0.0` default. If we make a list option for this, should the certificate be regenerated if it gets changed?
