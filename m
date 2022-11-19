From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/security/wrappers: fix for #98863
Date: Sat, 19 Nov 2022 21:24:10 +0000
Message-ID: <201536.rc1027145147@nixpkgs.nixlore.dev>
In-Reply-To: <201536.patch.c01df3508556@nixpkgs.nixlore.dev>
References: <201536@nixpkgs.nixlore.dev> <201536.patch.c01df3508556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201536#discussion_r1027145147
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -125,113 +126,120 @@ static int make_caps_ambient(const char *self_path) {
> [...]
> +    }
> 
>      // Read the capabilities set on the wrapper and raise them in to
>      // the ambient set so the program we're wrapping receives the
>      // capabilities too!
> -    if (make_caps_ambient(self_path) != 0) {
> -        free(self_path);
> +    if (make_caps_ambient(exe_fd) != 0) {

Hm, if we allow just-execute under no-new-priv, should we just log a warning here and go on anyway?
