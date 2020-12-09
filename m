From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Wed, 09 Dec 2020 21:55:57 +0000
Message-ID: <93659.rc539677743@nixpkgs.nixlore.dev>
In-Reply-To: <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r539677743
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/gnupg.nix b/nixos/modules/security/gnupg.nix
> @@ -0,0 +1,270 @@
> [...]
> +        ";
> +      };
> +    };
> +    type = types.attrsOf (types.submodule ({name, config, ...}: {
> +      options = {
> +        gpg = lib.mkOption {
> +          type = types.path;
> +          default =

Perhaps this will cause the manual to depend on the configuration? Since the default value shows up in the generated option documentation. It might be necessary to use `defaultText` to break this dependency.
