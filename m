From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: allow openssl override
Date: Mon, 15 Feb 2021 01:17:21 +0000
Message-ID: <112989.rc575898247@nixpkgs.nixlore.dev>
In-Reply-To: <112989.rc575894596@nixpkgs.nixlore.dev>
References: <112989@nixpkgs.nixlore.dev> <112989.rc575894596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112989#discussion_r575898247
X-GitHub-Login: happysalada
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

Thanks for you're review!

Since this is for people to override, it's a relatively advanced use in my opinion. It feels that if it people are using it, they will be able to diagnose why it failed.

I tried to find where that came from, I found the commit, but not information on why that is
https://github.com/NixOS/nixpkgs/commit/2a73de6e6c7899e34b8cd8f3a625e7c18d3ead33#diff-f5b7dbc04ba0ca072daeaf5979283b10ca66353bf749e1854fae65d80d4afc78

If you feel uncomfortable merging this change, I understand. Let me know and I'll try to get more opinions on it.
