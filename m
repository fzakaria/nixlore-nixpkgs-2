From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add option to control how pam_unix hashes passwords
Date: Thu, 30 Mar 2023 22:29:48 +0000
Message-ID: <208603.rc1153850043@nixpkgs.nixlore.dev>
In-Reply-To: <208603.patch.5d7cd2ddb06a@nixpkgs.nixlore.dev>
References: <208603@nixpkgs.nixlore.dev> <208603.patch.5d7cd2ddb06a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208603#discussion_r1153850043
X-GitHub-Login: robryk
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

I expect the most common case to be that the password is used to unwrap decryption keys _for the very root filesystem that contains the shadow file_. In that case choosing a weak hash function does not help an attacker who wishes to decrypt the filesystem, and yet this docstring suggests otherwise. I'm not sure how to phrase it in a way that is both succinct and precise, sadly.
