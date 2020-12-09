From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Wed, 09 Dec 2020 22:23:59 +0000
Message-ID: <93659.rc539693261@nixpkgs.nixlore.dev>
In-Reply-To: <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r539693261
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/gnupg.nix b/nixos/modules/security/gnupg.nix
> @@ -0,0 +1,270 @@
> [...]
> +      used to decrypt secrets.
> +    '';
> +  };
> +};
> +config = lib.mkIf (cfg.secrets != {}) {
> +  # Because /run/user/0 is wiped out by pam_systemd when root logouts,
> +  # systemd.services.gpg-agent cannot put its socket in
> +  # the path expected by gpg: /run/user/0/gnupg/d.6qoenf9br6fajbkknuz1i6ts

Maybe I'm missing something obvious but why the `d.6qoenf9br6fajbkknuz1i6ts` name?
