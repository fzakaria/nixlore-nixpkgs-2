From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add option to control how pam_unix hashes passwords
Date: Fri, 31 Mar 2023 00:14:04 +0000
Message-ID: <208603.rc1153900500@nixpkgs.nixlore.dev>
In-Reply-To: <208603.rc1153850043@nixpkgs.nixlore.dev>
References: <208603@nixpkgs.nixlore.dev> <208603.rc1153850043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208603#discussion_r1153900500
X-GitHub-Login: obadz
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

I believe you are talking of whole-disk-encryption. In that case, the decryption passphrase and login password are independent (and in general different, especially if there is more than one user).

ecryptfs & friends are generally used to encrypt user home directories, not /etc/shadow. For convenience the passphrase is encrypted using the login password of each user, so being able to brute force these is an issue.
