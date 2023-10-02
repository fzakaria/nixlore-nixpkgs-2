From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qhyccd_sdk: init at 23.09.06
Date: Mon, 02 Oct 2023 07:06:51 +0000
Message-ID: <254714.rc1342339611@nixpkgs.nixlore.dev>
In-Reply-To: <254714.rc1324283952@nixpkgs.nixlore.dev>
References: <254714@nixpkgs.nixlore.dev> <254714.rc1324283952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254714#discussion_r1342339611
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhyccd_sdk/package.nix b/pkgs/by-name/qh/qhyccd_sdk/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +    mkdir -p $out/sbin
> +
> +    substituteInPlace ./install.sh ./distclean.sh ./uninstall.sh \
> +      --replace /lib/udev $out/lib/udev \
> +      --replace /etc/udev $out/etc/udev \
> +      --replace "cp -a sbin/fxload" "# cp -a /sbin/fxload" \
> +      --replace /usr/local $out/usr/local \

changing it to a single line as above create a weird error 

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/rhb555nq1mzavnlx2fl5hdbsm5mnvl6n-sdk_linux64_23.09.06.tgz
source root is sdk_linux64_23.09.06
setting SOURCE_DATE_EPOCH to timestamp 1693982460 of file sdk_linux64_23.09.06/usr/local/fx3load/fxload
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
building
/nix/store/7cni7ndy2pm18ysl5znq6znb30sxp156-stdenv-linux/setup: line 1605: --replace: command not found

```
