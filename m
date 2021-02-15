From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: allow openssl override
Date: Mon, 15 Feb 2021 14:51:03 +0000
Message-ID: <112989.rc576244600@nixpkgs.nixlore.dev>
In-Reply-To: <112989.patch.fb0c10bbdb83@nixpkgs.nixlore.dev>
References: <112989@nixpkgs.nixlore.dev> <112989.patch.fb0c10bbdb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112989#discussion_r576244600
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -81,7 +82,7 @@ in stdenv.mkDerivation ({
>      ./otp_build autoconf
>    '';
>  
> -  configureFlags = [ "--with-ssl=${openssl.dev}" ]
> +  configureFlags = [ "--with-ssl=${opensslPackage.dev}" ]

We have helper functions to fallback to the default output in case a special output does not exists:

```suggestion
  configureFlags = [ "--with-ssl=${lib.getDev opensslPackage}" ]
```
