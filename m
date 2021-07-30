From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsirec: init at unstable-2019-03-03
Date: Fri, 30 Jul 2021 06:41:04 +0000
Message-ID: <131995.rc679685930@nixpkgs.nixlore.dev>
In-Reply-To: <131995.patch.1df6380151be@nixpkgs.nixlore.dev>
References: <131995@nixpkgs.nixlore.dev> <131995.patch.1df6380151be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131995#discussion_r679685930
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lsirec/default.nix b/pkgs/os-specific/linux/lsirec/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    substituteInPlace sbrtool.py \
> +      --replace '/usr/bin/python3' '${python3}/bin/python'
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"

mkdir is not needed with `install -D`
> -D     create  all leading components of DEST except the last, or all components of --target-di‐
              rectory, then copy SOURCE to DEST
