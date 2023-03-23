From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betterbird: init at 102.8.0-bb30
Date: Thu, 23 Mar 2023 14:38:41 +0000
Message-ID: <217930.rc1146301654@nixpkgs.nixlore.dev>
In-Reply-To: <217930@nixpkgs.nixlore.dev>
References: <217930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217930#discussion_r1146301654
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/betterbird.diff b/pkgs/applications/networking/mailreaders/thunderbird/betterbird.diff
> @@ -0,0 +1,44 @@
> [...]
> + +# See https://github.com/AyatanaIndicators/libayatana-appindicator/issues/46 for build instructions.
> + +# You need: sudo aptitude install libdbusmenu-gtk3-dev
> + +
> +-+CFLAGS=`pkg-config --cflags gtk+-3.0 glib-2.0` \
> +-+  -I/usr/include/libdbusmenu-glib-0.4/ \
> +-+  -I/usr/include/libdbusmenu-gtk3-0.4/ \
> +-+  -I/usr/include/glib-2.0
> +++CFLAGS=`pkg-config --cflags dbusmenu-gtk3-0.4` \

Best practice is not relying on propagation for direct dependencies. It would break if ever the package moved some of the dependencies from `Requires` to `Requires.private` (not that I think it will ever happen in the case of a ~~dead~~ Ubuntu-maintained package like this one)

```suggestion
++CFLAGS=`pkg-config --cflags gtk+-3.0 glib-2.0 dbusmenu-gtk3-0.4` \
```
