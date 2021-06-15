From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ucarp: init at 1.5.2 / nixos/ucarp: init / nixos/test/ucarp: init
Date: Tue, 15 Jun 2021 16:03:27 +0000
Message-ID: <126785.rc651937308@nixpkgs.nixlore.dev>
In-Reply-To: <126785.patch.8673a40eda67@nixpkgs.nixlore.dev>
References: <126785@nixpkgs.nixlore.dev> <126785.patch.8673a40eda67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126785#discussion_r651937308
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ucarp.nix b/nixos/modules/services/networking/ucarp.nix
> @@ -0,0 +1,206 @@
> [...]
> +
> +        Either <literal>pass</literal> or <literal>passwordFile</literal> must
> +        be set.
> +      '';
> +      default = null;
> +    };
> +
> +    passwordFile = mkOption {

I suggest we do not make it easy for people. If someone really wants to shoot themselves in the foot, or has a legitimate use case of why it is OK to store a password in the nix store, they can always do this:
```
networking.ucarp.passwordFile = pkgs.writeText "badidea.txt" "password-everyone-on-this-server-can-read";
```
```
