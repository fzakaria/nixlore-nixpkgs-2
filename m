From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] implement fscrypt for PAM
Date: Wed, 17 Feb 2021 16:31:42 +0000
Message-ID: <101604.rc577759650@nixpkgs.nixlore.dev>
In-Reply-To: <101604.patch.36a3b9d6b131@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev> <101604.patch.36a3b9d6b131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604#discussion_r577759650
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -207,6 +207,14 @@ let
>          '';
>        };
>  
> +      enableFscrypt = mkOption {
> +        default = config.security.pam.enableFscrypt;

It isn't clear to me why we need two options for this (e.g. `config.security.pam.enableOTPW` does the same but I don't immediately see an obvious reason for it / understand that part of the module).

Update: After looking at this a bit closer it seems like this part (`pamOpts` function, etc.) does the actual work to set/apply the config per PAM program/service and `config.security.pam.enableFscrypt` is used as a convenience option to easily enable it for all programs/services - in that case it might make sense to have both but `security.pam.services.<name>.enableFscrypt` is basically only useful to disable/blacklist it for some PAM programs/services or for "whitelisting" but then `pkgs.fscrypt-experimental` won't be installed (though it shouldn't be required anyway, only for the setup?)).

**Update2:** E.g. for eCryptfs only `security.pam.enableEcryptfs` is used, not the second per program/service option.
(And I'm also not sure if the NixOS approach of setting this for every PAM program/service by default makes that much sense - e.g. in the Arch Wiki it's only set for `system-login` and `passwd`: https://wiki.archlinux.org/index.php/Fscrypt#PAM_module)
