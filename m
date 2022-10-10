From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxcrypt: Remaining changes
Date: Mon, 10 Oct 2022 08:17:50 +0000
Message-ID: <195271.rc991019115@nixpkgs.nixlore.dev>
In-Reply-To: <195271.r1135615635@nixpkgs.nixlore.dev>
References: <195271@nixpkgs.nixlore.dev> <195271.r1135615635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195271#discussion_r991019115
X-GitHub-Login: oxalica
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

What's the rationale for this change? sha-512 `$6$` is still allowed as `good_schemes`.
Also note that `yescrypt` is the default method when calling `mkpassword` without `-m`.
