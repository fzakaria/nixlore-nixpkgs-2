From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: Add support for `-display dbus` on Linux
Date: Sun, 16 Oct 2022 23:27:24 +0000
Message-ID: <196314.rc996524278@nixpkgs.nixlore.dev>
In-Reply-To: <196314.patch.0f4950f38c41@nixpkgs.nixlore.dev>
References: <196314@nixpkgs.nixlore.dev> <196314.patch.0f4950f38c41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196314#discussion_r996524278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -165,7 +166,9 @@ stdenv.mkDerivation rec {
>      ++ lib.optional libiscsiSupport "--enable-libiscsi"
>      ++ lib.optional smbdSupport "--smbd=${samba}/bin/smbd"
>      ++ lib.optional uringSupport "--enable-linux-io-uring"
> -    ++ lib.optional canokeySupport "--enable-canokey";
> +    ++ lib.optional canokeySupport "--enable-canokey"
> +    ++ lib.optional dbusDisplaySupport "--enable-dbus-display"
> +    ++ lib.optional dbusDisplaySupport "--enable-modules";

```suggestion
    ++ lib.optionals dbusDisplaySupport ] "--enable-dbus-display" "--enable-modules" ];
```
