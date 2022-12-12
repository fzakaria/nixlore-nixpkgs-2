From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtwitch: init at 2.6.0
Date: Mon, 12 Dec 2022 07:11:15 +0000
Message-ID: <200148.rc1045468169@nixpkgs.nixlore.dev>
In-Reply-To: <200148.rc1044458776@nixpkgs.nixlore.dev>
References: <200148@nixpkgs.nixlore.dev> <200148.rc1044458776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200148#discussion_r1045468169
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/wtwitch/default.nix b/pkgs/tools/video/wtwitch/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +        streamlink
> +      ])}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Terminal user interface for Twitch";
> +    homepage = "https://github.com/krathalan/wtwitch";
> +    license = licenses.gpl3;

yep, that got called out in another change, and this pr predates it; sorry.

as to `platforms`, for tools that are cross (I have tested this one on darwin and linux, and it should work on bsd too) I tend to leave that all, meaning we get `lib.platforms.all` implicitly? is that a bad pattern?
