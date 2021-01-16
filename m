From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add lua support
Date: Sat, 16 Jan 2021 17:52:41 +0000
Message-ID: <109551.rc558982650@nixpkgs.nixlore.dev>
In-Reply-To: <109551.patch.210cea33c8f7@nixpkgs.nixlore.dev>
References: <109551@nixpkgs.nixlore.dev> <109551.patch.210cea33c8f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109551#discussion_r558982650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -12,13 +13,15 @@ stdenv.mkDerivation rec {
>    pname = "dovecot";
>    version = "2.3.13";
>  
> -  nativeBuildInputs = [ perl pkgconfig ];
> +  # autoreconfHook can be removed as soon as the patch to fix the lua build below is removed
> +  nativeBuildInputs = [ autoreconfHook perl pkgconfig ];

```suggestion
  nativeBuildInputs = [ autoreconfHook perl pkg-config ];
```
