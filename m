From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certifi: Update and use system ca-bundle
Date: Thu, 08 Dec 2022 15:16:30 +0000
Message-ID: <205127.rc1043470141@nixpkgs.nixlore.dev>
In-Reply-To: <205127.rc1043411127@nixpkgs.nixlore.dev>
References: <205127@nixpkgs.nixlore.dev> <205127.rc1043411127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205127#discussion_r1043470141
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
> @@ -1,23 +1,30 @@
> [...]
> -    hash = "sha256-B6LO6AfG9cfpyNI7hj3VjmGTFsrrIkDYO4gPMkZY74w=";
> +    hash = "sha256-r6TJ6YGL0cygz+F6g6wiqBfBa/QKhynZ92C6lHTZ2rI=";
>    };
>  
> +  postPatch = ''
> +    # Use our systemwide ca-bundle
> +    substituteInPlace certifi/core.py \
> +      --replace "return _CACERT_PATH" 'return "${cacert}/etc/ssl/certs/ca-bundle.crt"'

Updated the patch and also readded support for `NIX_SSL_CERT_FILE`. PTAL.
