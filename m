From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android MTP issue in KDE: org.kde.kmtpd5: No such file or directory
Date: Wed, 12 Jan 2022 21:53:15 +0000
Message-ID: <151397.c1011485924@nixpkgs.nixlore.dev>
In-Reply-To: <151397@nixpkgs.nixlore.dev>
References: <151397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151397#issuecomment-1011485924
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a KDE problem, but possibly a udev/libmtp one, and specific to NixOS, since this seems to work on other distributions. For reference, even with `services.udev.packages = [ pkgs.libmtp ];`, KDE doesn't detect connected android devices, but neither `nix run nixpkgs#android-file-transfer` does, unless you run it as root (e.g. with `kdesu`). Maybe user should be added to some group?
