From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apptainer Cannot open pixbuf loader module file
Date: Wed, 05 Apr 2023 17:11:21 +0000
Message-ID: <224828.c1497845025@nixpkgs.nixlore.dev>
In-Reply-To: <224828@nixpkgs.nixlore.dev>
References: <224828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224828#issuecomment-1497845025
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which platform did you run the image on?

> This is the build source [r2.yswtrue.com/apptainer.tar.gz](r2.yswtrue.com/apptainer.tar.gz).

For people trying to get the file, it is at https://r2.yswtrue.com/apptainer.tar.gz , inside which are the Apptainer/Singularity definition file and files to be copied into the image with the `%files` section. The directory hierarchy is:
```
$ tree -a
.
├── keyrings
│   ├── appstore.gpg
│   └── deepin-archive-keyring.gpg
├── wechat-web-devtools.def
└── xdg-open

1 directory, 4 files
```
The content of `wechat-web-devtools.def` is:
```singularity
Bootstrap: docker
From: debian:buster

%post
  apt update
  apt install ca-certificates -y
  cat <<EOF > /etc/apt/sources.list
deb [by-hash=force] https://community-packages.deepin.com/deepin/ apricot main contrib non-free
deb https://com-store-packages.uniontech.com/appstore deepin appstore
EOF
  apt update
  dpkg --add-architecture i386
  apt install -y --no-install-recommends locales procps x11-utils socat file python2
  echo 'zh_CN.UTF-8 UTF-8' > /etc/locale.gen
  locale-gen
  apt install -y --install-recommends github.cytle.wechat-web-devtools
  DEBIAN_FRONTEND=noninteractive apt install -y fonts-wqy-microhei libglib2.0-0 libnss3 libgdk-pixbuf2.0-0 libgconf-2-4 libxss1 libasound2 libatk1.0-0 libcups2 libdrm2 xorg gtk+3.0
  rm -rvf /usr/share/icons/Adwaita
  find /var/lib/apt/lists -type f -delete
  find /var/cache -type f -delete
  find /var/log -type f -delete
  find /usr/share/doc -type f -delete
  find /usr/share/man -type f -delete
  find /usr/share/locale -type f -delete

%environment
  export DEBIAN_FRONTEND=noninteractive
  export GTK_IM_MODULE="fcitx"
  export XMODIFIERS="@im=fcitx"
  export QT_IM_MODULE="fcitx"
  export LANG=zh_CN.UTF-8
  export LANGUAGE=zh_CN.UTF-8
  export LC_ALL=zh_CN.UTF-8
  export LANG=zh_CN.UTF-8
  export TZ=UTC-8

%files
  keyrings/deepin-archive-keyring.gpg /etc/apt/trusted.gpg.d/
  keyrings/appstore.gpg   /etc/apt/trusted.gpg.d/
  xdg-open /usr/bin/
```
