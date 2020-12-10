From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Thu, 10 Dec 2020 23:57:31 +0000
Message-ID: <93659.rc540588812@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc539693261@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc539693261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r540588812
X-GitHub-Login: ju1m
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

It's the standard socket path used by GnuPG, derived from the given `--homedir`. With the workarounds used here, `gpg`/`gpg-agent` cannot create this standard socket and default to `<homedir>/S.gpg-agent`. This is wanted here to keep the `gpg-agent` alive, because when `root` logouts its `/run/user/0/` is removed and `gpg-agent` would no longer be accessible, detect that and kill itself.
See also https://github.com/gpg/gnupg/commit/aab8a0b05292b0d06e3001a0b289224cb7156dbd
