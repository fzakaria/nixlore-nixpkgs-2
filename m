From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi: web interface doesn't work
Date: Mon, 08 Nov 2021 22:41:21 +0000
Message-ID: <145116.c963640563@nixpkgs.nixlore.dev>
In-Reply-To: <145116@nixpkgs.nixlore.dev>
References: <145116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145116#issuecomment-963640563
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aanderse and thanks for answering... here is the screenshot:
![20211108_23h28m14s_grim](https://user-images.githubusercontent.com/834719/140828913-2b60a1f5-05c0-4d97-b4c6-6f758b4ed779.jpeg)

But I found out another important detail. I really do not install kodi alone, but I use exactly the following expression:
```nix
    kodiDistro = kodi.withPackages (kpkgs: with kpkgs; [
      inputstreamhelper
      inputstream-adaptive
      inputstream-ffmpegdirect
      inputstream-rtmp
      pvr-iptvsimple
      vfs-sftp
      vfs-libarchive
    ]);
```
and then I add this `kodiDistro` to `environment.systemPackages`. I've just verified that the issue shows only with such configuration, but I don't know why. There's no "chorus" or "webinterface" distinct sub-package so I don't know if the above configuration is missing something.
