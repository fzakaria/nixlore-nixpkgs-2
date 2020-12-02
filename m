From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetch-kde-qt.sh: support current layout of download.kde.org
Date: Wed, 02 Dec 2020 12:11:42 +0000
Message-ID: <104684.c737191641@nixpkgs.nixlore.dev>
In-Reply-To: <104684@nixpkgs.nixlore.dev>
References: <104684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104684#issuecomment-737191641
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @SuperSandro2000 (don't know if you're the right one to ask)
> 
> I can definitely merge it and as it is not something bootstrap, stdenv or other very crucial parts I feel comfortable when it works.
> 
> But I found another bug:
> 
> ```
> FINISHED --2020-12-02 10:18:34--
> Total wall clock time: 3m 37s
> Downloaded: 101 files, 888K in 0.3s (3.41 MB/s)
> --2020-12-02 10:18:34--  https://download.kde.org/kde/ftp/stable/frameworks/5.73/portingAids/kxmlrpcclient-5.73.0.tar.xz.mirrorlist
> Resolving download.kde.org (download.kde.org)... 168.119.32.158, 2a01:4f8:242:1ed5::3
> Connecting to download.kde.org (download.kde.org)|168.119.32.158|:443... connected.
> HTTP request sent, awaiting response... 404 Not Found
> 2020-12-02 10:18:35 ERROR 404: Not Found
> ```

How did you trigger this? What's the content of your fetch.sh in pkgs/development/libraries/kde-framework? That "ftp" in the path looks suspicious. It should be something like https://download.kde.org/stable/frameworks/5.73/
