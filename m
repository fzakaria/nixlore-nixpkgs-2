From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Tue, 13 Dec 2022 16:37:19 +0000
Message-ID: <204713.rc1047416032@nixpkgs.nixlore.dev>
In-Reply-To: <204713.patch.6cb4b4495e2d@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev> <204713.patch.6cb4b4495e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#discussion_r1047416032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdadm/default.nix b/pkgs/os-specific/linux/mdadm/default.nix
> @@ -38,6 +38,17 @@ stdenv.mkDerivation rec {
> [...]
> +    install -D -m 755 misc/mdcheck ''${out}/bin/mdcheck
> +    wrapProgram $out/bin/mdcheck \
> +      --prefix PATH : ''${out}/bin:${lib.makeBinPath [ coreutils util-linux findutils gnugrep ]}
> +
> +    sed -i \
> +      -e "s@/usr/share/mdadm/mdcheck@''${out}/bin/mdcheck@" \
> +      -e "s@ExecStartPre=-/usr/lib/mdadm/mdadm_env.sh@@" \
> +      ''${out}/lib/systemd/system/mdcheck* ''${out}/lib/systemd/system/mdmonitor*

```suggestion
      --prefix PATH : $out/bin:${lib.makeBinPath [ coreutils util-linux findutils gnugrep ]}

    sed -i \
      -e "s@/usr/share/mdadm/mdcheck@$out/bin/mdcheck@" \
      -e "s@ExecStartPre=-/usr/lib/mdadm/mdadm_env.sh@@" \
      $out/lib/systemd/system/mdcheck* $out/lib/systemd/system/mdmonitor*
```

If the module adds the mdadm package globally we don't need to prefix $out/bin
