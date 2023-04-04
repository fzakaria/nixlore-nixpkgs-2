From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add option to control how pam_unix hashes passwords
Date: Tue, 04 Apr 2023 16:30:45 +0000
Message-ID: <208603.rc1157500494@nixpkgs.nixlore.dev>
In-Reply-To: <208603.rc1153850043@nixpkgs.nixlore.dev>
References: <208603@nixpkgs.nixlore.dev> <208603.rc1153850043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208603#discussion_r1157500494
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1184,6 +1184,19 @@ in
> [...]
> +      default = "sha512";
> +      type = types.str;
> +      description = lib.mdDoc ''
> +        Arguments to the pam_unix module.
> +
> +        Consider switching to "yescrypt rounds=10" for
> +        better resistance against brute force, especially if
> +        your login password is used as a key for encrypted

This affects the default for e.g. passwd.
