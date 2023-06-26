From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting environment variables during bootctl setup
Date: Mon, 26 Jun 2023 06:23:01 +0000
Message-ID: <141715.c1606732281@nixpkgs.nixlore.dev>
In-Reply-To: <141715@nixpkgs.nixlore.dev>
References: <141715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141715#issuecomment-1606732281
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anybody else who passes by, here is a fix that does not involve copying the systemd-boot module into your config.

Add this to your config:

```nix
systemd.package = pkgs.runCommand pkgs.systemd.name
  {
    inherit (pkgs.systemd) outputs passthru meta;
    nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
  } ''
  cp -r ${pkgs.systemd} $out
  ln -s ${pkgs.systemd.man} $man
  ln -s ${pkgs.systemd.dev} $dev
  chmod -R u+w $out
  wrapProgram $out/bin/bootctl --set SYSTEMD_RELAX_ESP_CHECKS 1
'';
```

I ran into a similar issue where SYSTEMD_RELAX_ESP_CHECKS is needed (my /boot is mounted with FUSE), and fixed it using the above.
