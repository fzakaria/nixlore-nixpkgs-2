From: "olegkapitonov" <olegkapitonov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix MTP support on KDE Plasma and Dolphin
Date: Wed, 19 Jan 2022 06:05:53 +0000
Message-ID: <155405.c1016114577@nixpkgs.nixlore.dev>
In-Reply-To: <155405@nixpkgs.nixlore.dev>
References: <155405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155405#issuecomment-1016114577
X-GitHub-Login: olegkapitonov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, @hqurve!

Your log shows that this part of my fix

```
postInstall = ''
  sed 's,Exec=.*,Exec=${lsuper.kio}/libexec/kf5/kiod5,' "$out/share/dbus-1/services/org.kde.kmtpd5.service"
'';
```

somehow didn't apply in your configuration. Maybe something wrong with your overlay.
Please check `share/dbus-1/services/org.kde.kmtpd5.service` file in `kio-extras` derivation and ensure that `Exec=` points into the `kio` derivation, not `kio-extras`.
