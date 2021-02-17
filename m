From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] implement fscrypt for PAM
Date: Wed, 17 Feb 2021 17:13:08 +0000
Message-ID: <101604.rc577792115@nixpkgs.nixlore.dev>
In-Reply-To: <101604.patch.36a3b9d6b131@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev> <101604.patch.36a3b9d6b131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604#discussion_r577792115
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -886,6 +904,7 @@ in
>          vlock = {};
>          xlock = {};
>          xscreensaver = {};
> +        fscrypt = {};

Is that part actually required / what is the use-case here?
**Update:** https://github.com/google/fscrypt#allowing-fscrypt-to-check-your-login-passphrase explains it and we seem to have a restrictive `/etc/pam.d/other`. But I'm starting to get the feeling that our NixOS module for PAM could need a rewrite and uses a bit of a lazy approach (setting options of every PAM module/service instead of only the ones that need it).
