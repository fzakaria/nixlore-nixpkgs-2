From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Thu, 16 Sep 2021 20:14:28 +0000
Message-ID: <136777.rc710443251@nixpkgs.nixlore.dev>
In-Reply-To: <136777.rc703501442@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.rc703501442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r710443251
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -1,123 +1,211 @@
> [...]
> +# Used for tests only
>  , runCommand
>  , cacert
>  , openssl
>  }:
>  
> +# extraCertificates should be paths or strings.
> +assert lib.length (lib.filter (f: !(builtins.isPath f || builtins.isString f)) extraCertificates) == 0;

I'm going to rip this out, since I have those anyway in the NixOS module and this is needlessly complicated.
