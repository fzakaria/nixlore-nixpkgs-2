From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxcrypt: Remaining changes
Date: Mon, 10 Oct 2022 16:32:05 +0000
Message-ID: <195271.rc991469198@nixpkgs.nixlore.dev>
In-Reply-To: <195271.rc991019115@nixpkgs.nixlore.dev>
References: <195271@nixpkgs.nixlore.dev> <195271.rc991019115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195271#discussion_r991469198
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/user-mgmt.chapter.md b/nixos/doc/manual/configuration/user-mgmt.chapter.md
> @@ -32,8 +32,7 @@ account will cease to exist. Also, imperative commands for managing users and
>  groups, such as useradd, are no longer available. Passwords may still be
>  assigned by setting the user\'s
>  [hashedPassword](#opt-users.users._name_.hashedPassword) option. A
> -hashed password can be generated using `mkpasswd -m
> -  sha-512`.
> +hashed password can be generated using `mkpasswd -m yescrypt`.

I'll reference https://fedoraproject.org/wiki/Changes/yescrypt_as_default_hashing_method_for_shadow, where the author of libxcrypt explains why sha256crypt & sha512crypt are not optimal.

I'm aware it is the default, the ordering comes from the order in https://github.com/besser82/libxcrypt/blob/v4.4.28/lib/hashes.conf#L41.

I'm fine with removing the `-m` parameter entirely, and I'm against sticking with sha512 explicitly, because documentation gets outdated far too quickly.
