From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lighttpd: support new authentication modules
Date: Sun, 15 Aug 2021 00:01:59 +0000
Message-ID: <133658.rc689006548@nixpkgs.nixlore.dev>
In-Reply-To: <133658.patch.5710a74b3ae0@nixpkgs.nixlore.dev>
References: <133658@nixpkgs.nixlore.dev> <133658.patch.5710a74b3ae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133658#discussion_r689006548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
> @@ -1,15 +1,22 @@
> [...]
>  assert enableMagnet -> lua5_1 != null;
>  assert enableMysql -> libmysqlclient != null;
>  assert enableLdap -> openldap != null;
> +assert enablePam -> linux-pam != null;
> +assert enableSasl -> cyrus_sasl != null;
>  assert enableWebDAV -> sqlite != null;
>  assert enableWebDAV -> libuuid != null;
>  assert enableExtendedAttrs -> attr != null;

This ``? null`` things can go all away. Those packages are never null by default and this only causes more issues than it fixes.
