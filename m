From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chataigne: init at 1.8.0
Date: Sun, 08 Aug 2021 14:21:00 +0000
Message-ID: <131872.rc684782517@nixpkgs.nixlore.dev>
In-Reply-To: <131872.patch.7769d6e517b1@nixpkgs.nixlore.dev>
References: <131872@nixpkgs.nixlore.dev> <131872.patch.7769d6e517b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131872#discussion_r684782517
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/chataigne/default.nix b/pkgs/applications/misc/chataigne/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    url = "https://benjamin.kuperberg.fr/chataigne/user/data/Chataigne-linux-x64-1.8.0.AppImage";
> +    name="${pname}-${version}.AppImage";
> +    sha512 = "aHo+8U0jRczJHQwMMmvNYpWdamensO5hpIIHgaayvvI+NFoN4Hb9VhVY9vJgv5OkzktjhfTs4WsB+SHUDjQF2Q==";
> +  };
> +  curlWithGnutls = pkgs.curl.override { gnutlsSupport = true; sslSupport = false; };
> +in
> +appimageTools.wrapType2 {
> +  inherit name src;

It's preferable to inherit `pname` and `version` instead of `name`. Doing so produces the same `name`, but the extra attributes help our tooling.
