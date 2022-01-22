From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix MTP support on KDE Plasma and Dolphin
Date: Sat, 22 Jan 2022 12:49:59 +0000
Message-ID: <155405.rc790139651@nixpkgs.nixlore.dev>
In-Reply-To: <155405.patch.a2415efca6b4@nixpkgs.nixlore.dev>
References: <155405@nixpkgs.nixlore.dev> <155405.patch.a2415efca6b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155405#discussion_r790139651
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kio-extras.nix b/pkgs/applications/kde/kio-extras.nix
> @@ -19,5 +19,11 @@ mkDerivation {
>      kpty syntax-highlighting libmtp libssh openexr openslp
>      phonon qtsvg samba solid gperf
>    ];
> +
> +  # org.kde.kmtpd5 DBUS service launches kiod5 binary from kio derivation, not from kio-extras
> +  postInstall = ''
> +    sed 's,Exec=.*,Exec=${kio}/libexec/kf5/kiod5,' "$out/share/dbus-1/services/org.kde.kmtpd5.service"

```suggestion
    substituteInPlace $out/share/dbus-1/services/org.kde.kmtpd5.service \
      --replace Exec=$out Exec=${kio}
```
