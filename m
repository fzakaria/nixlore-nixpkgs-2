From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Tue, 14 Jul 2020 19:38:55 +0000
Message-ID: <93073.rc454597692@nixpkgs.nixlore.dev>
In-Reply-To: <93073.rc454331097@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.rc454331097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r454597692
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -1030,6 +1040,36 @@ in
> [...]
> +        ln -s "${systemd}/example/tmpfiles.d/static-nodes-permissions.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-nologin.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-nspawn.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-tmp.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/tmp.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/var.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/x11.conf"

Why? It's part of the systemd package. Putting it in `nixos/modules/services/x11/xserver.nix` would just result in

```
systemd.tmpfiles.packages = [(pkgs.runCommand "x11-tmpfiles" {} ''
  mkdir -p $out/lib/tmpfiles.d
  cd $out/lib/tmpfiles.d

  ln -s "${systemd}/example/tmpfiles.d/x11.conf"
'')];
```

Is that really better?
