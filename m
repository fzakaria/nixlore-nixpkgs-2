From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Thu, 11 Feb 2021 00:12:19 +0000
Message-ID: <112682.rc574175954@nixpkgs.nixlore.dev>
In-Reply-To: <112682.rc574126627@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev> <112682.rc574126627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#discussion_r574175954
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/uptermd.nix b/nixos/modules/services/networking/uptermd.nix
> @@ -0,0 +1,81 @@
> [...]
> +          Port the server will listen on.
> +        '';
> +      };
> +
> +      listenAddress = mkOption {
> +        type = types.str;
> +        default = "127.0.0.1";
> +        example = "[::]";

Using `net.ipv6.bindv6only` and defaulting to `[::]` is the sane way to default to a dualstacked bind.
