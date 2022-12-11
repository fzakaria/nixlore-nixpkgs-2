From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Sun, 11 Dec 2022 18:09:34 +0000
Message-ID: <166858.rc1045275471@nixpkgs.nixlore.dev>
In-Reply-To: <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev> <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r1045275471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -42,6 +14,47 @@ buildGoModule rec {
> [...]
> +    rsync
> +    squashfsTools
> +    xz
> +
> +    (writeShellScriptBin "apparmor_parser" ''
> +      exec '${apparmor-parser}/bin/apparmor_parser' -I '${apparmor-profiles}/etc/apparmor.d' "$@"
> +    '')
> +  ] ++ (lib.optionals useQemu [ qemu-utils qemu_kvm ]);

```suggestion
  ] ++ lib.optionals useQemu [ qemu-utils qemu_kvm ];
```
