From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Mon, 02 Oct 2023 12:37:28 +0000
Message-ID: <250792.rc1342632544@nixpkgs.nixlore.dev>
In-Reply-To: <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1342632544
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +              password = mkOption {
> +                type = types.str;
> +                description = mdDoc ''
> +                  Shared secret token to authenticate the client.
> +                  Make sure this matches your client's config.
> +                '';
> +              };

Although it's a deviation from the original setting format, maybe it would be better to add an option named `passwordFile`, and then generate a copy of the configfile during `ExecStart` which has the secret injected? Same goes for the client password.
