From: "obfusk" <obfusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jiten: init at 1.0.0
Date: Sat, 17 Apr 2021 11:03:15 +0000
Message-ID: <110900.rc615241472@nixpkgs.nixlore.dev>
In-Reply-To: <110900.rc615002952@nixpkgs.nixlore.dev>
References: <110900@nixpkgs.nixlore.dev> <110900.rc615002952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110900#discussion_r615241472
X-GitHub-Login: obfusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jiten/default.nix b/pkgs/applications/misc/jiten/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  preBuild = ''
> +    export JITEN_VERSION=${version}   # override `git describe`
> +    export JITEN_FINAL=yes            # build & package *.sqlite3
> +  '';
> +
> +  postPatch = ''
> +    sed -i 's!/bin/bash!'"$(command -v bash)"'!' Makefile jiten/res/jmdict/Makefile

We can. Thanks!
