From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Wed, 01 Mar 2023 01:14:38 +0000
Message-ID: <217728.rc1120997843@nixpkgs.nixlore.dev>
In-Reply-To: <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1120997843
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,95 +1,93 @@
> [...]
> -    "localstatedir=\${TMPDIR}"
> -    "plymouthd_confdir=${placeholder "out"}/etc/plymouth"
> -    "plymouthd_defaultsdir=${placeholder "out"}/share/plymouth"
> -    "sysconfdir=${placeholder "out"}/etc"
> -  ];
> +  postPatch = ''
> +    substituteInPlace meson.build \
> +      --replace "run_command(['scripts/generate-version.sh'], check: true).stdout().strip()" "'${version}'"

```suggestion
    substituteInPlace meson.build \
      --replace "'PLYMOUTH_THEME_PATH', plymouth_theme_path" "'PLYMOUTH_THEME_PATH', '/etc/plymouth/themes'" \
      --replace "'PLYMOUTH_PLUGIN_PATH', plymouth_plugin_path" "'PLYMOUTH_PLUGIN_PATH', '/etc/plymouth/plugins/'" \
      --replace "'PLYMOUTH_POLICY_DIR', plymouth_policy_dir" "'PLYMOUTH_POLICY_DIR', '/etc/plymouth/'" \
      --replace "'PLYMOUTH_CONF_DIR', plymouth_conf_dir" "'PLYMOUTH_CONF_DIR', '/etc/plymouth/'" \
      --replace "run_command(['scripts/generate-version.sh'], check: true).stdout().strip()" "'${version}'"
```

Rewrite the C compile definitions like we (indirectly) did before with the autotools build system
