From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalonetray: 0.8.3 -> 0.8.4
Date: Mon, 30 Aug 2021 19:53:57 +0000
Message-ID: <136188.rc698764707@nixpkgs.nixlore.dev>
In-Reply-To: <136188.patch.c2f8476de0d9@nixpkgs.nixlore.dev>
References: <136188@nixpkgs.nixlore.dev> <136188.patch.c2f8476de0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136188#discussion_r698764707
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/stalonetray/default.nix b/pkgs/applications/window-managers/stalonetray/default.nix
> @@ -1,29 +1,63 @@
> [...]
> +      ''
> +        substituteInPlace configure.ac --replace '${ac_str}' '${ac_str_sub}'
> +        substituteInPlace stalonetray.xml.in --replace '${dtd_str}' '${dtd_str_sub}'
> +        autoupdate
> +        aclocal
> +        autoheader
> +        autoconf
> +        automake --add-missing

I think the canonical way to get this done in the correct order is adding `autoreconfHook` to `nativeBuildInputs`.
