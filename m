From: "Yureien" <Yureien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Fri, 22 Jul 2022 14:01:17 +0000
Message-ID: <176819.c1192607322@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1192607322
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac @SuperSandro2000 I've added some default modules based on which ones aren't needed for core functionality + the size of those packages.

Here are the optional modules at the moment:
```
enableChafa ? false
enableImageMagick ? false
enableOpenCLModule ? true
enableOpenGLModule ? true
enableVulkanModule ? true
enableWayland ? true
enableX11 ? true
enableXFCE ? false
```

The compulsory dependencies are:
```
dbus
dconf
glib
pciutils
zlib
```

Some of these aren't strictly necessary (pciutils for detecting GPU, dbus for detecting media, etc.) but considering they are most likely already present on the target and they're lightweight so I've added them.
