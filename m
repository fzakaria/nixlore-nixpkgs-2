From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-zfs: init at 2.0
Date: Fri, 15 Jul 2022 15:44:07 +0000
Message-ID: <181596.rc922290444@nixpkgs.nixlore.dev>
In-Reply-To: <181596.r1040473132@nixpkgs.nixlore.dev>
References: <181596@nixpkgs.nixlore.dev> <181596.r1040473132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181596#discussion_r922290444
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/plugins/zfs.nix b/pkgs/servers/monitoring/plugins/zfs.nix
> @@ -0,0 +1,40 @@
> [...]
> +    mkdir -p $out/bin
> +    sed -i 's#/usr/bin/python3#${python3}/bin/python#g' check_zfs.py
> +    sed -i 's#/usr/bin/sudo#${sudo}/bin/sudo#g' check_zfs.py
> +    sed -i 's#/sbin/zpool#${zfs}/bin/zpool#g' check_zfs.py
> +    sed -i 's#/sbin/zfs#${zfs}/bin/zfs#g' check_zfs.py
> +    cp ${n}.py $out/bin/${n}
> +    chmod +x $out/bin/${n}
> +  '';

Please add pre/post hooks.

Please use `install(1)` instead of `mkdir`/`cp` to install files into the derivation output. You can pass `-m 755` to make a file executable.

Please use `substituteInPlace` instead of `sed`.
