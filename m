From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetch-kde-qt.sh: support current layout of download.kde.org
Date: Thu, 03 Dec 2020 15:45:48 +0000
Message-ID: <104684.c738090195@nixpkgs.nixlore.dev>
In-Reply-To: <104684@nixpkgs.nixlore.dev>
References: <104684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104684#issuecomment-738090195
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without wget2 I get the following error:
>
> ```
> Removing stable/frameworks/5.73/portingAids/index.html?C=S;O=D.tmp.tmp since it should be rejected.
> 
> --2020-12-03 10:37:34--  https://download.kde.org/stable/frameworks/5.73/portingAids/?C=D;O=D
> Reusing existing connection to download.kde.org:443.
> HTTP request sent, awaiting response... 200 OK
> Length: unspecified [text/html]
> --2020-12-03 10:37:34--  https://download.kde.org/stable/frameworks/5.73/portingAids/?C=D;O=D
> Reusing existing connection to download.kde.org:443.
> HTTP request sent, awaiting response... 200 OK
> Length: unspecified [text/html]
> Saving to: ‘stable/frameworks/5.73/portingAids/index.html?C=D;O=D.tmp.tmp’
> 
> stable/frameworks/5.73/portingAids/index.html?     [ <=>                                                                                                 ]  15.77K  --.-KB/s    in 0.002s
> 
> 2020-12-03 10:37:34 (6.40 MB/s) - ‘stable/frameworks/5.73/portingAids/index.html?C=D;O=D.tmp.tmp’ saved [16147]
> 
> Removing stable/frameworks/5.73/portingAids/index.html?C=D;O=D.tmp.tmp since it should be rejected.
> 
> FINISHED --2020-12-03 10:37:34--
> Total wall clock time: 32s
> Downloaded: 101 files, 888K in 0.3s (2.85 MB/s)
> --2020-12-03 10:37:34--  https://download.kde.org/pub/kde/stable/frameworks/5.73/portingAids/kross-5.73.0.tar.xz.mirrorlist
> Resolving download.kde.org (download.kde.org)... 168.119.32.158, 2a01:4f8:242:1ed5::3
> Connecting to download.kde.org (download.kde.org)|168.119.32.158|:443... connected.
> HTTP request sent, awaiting response... 404 Not Found
> 2020-12-03 10:37:35 ERROR 404: Not Found
> ```
uhm.. I don't understand what caused the script to (wrongly) look at https://download.kde.org/pub/kde/stable/frameworks/.. while it was (correctly) looking at https://download.kde.org/stable/frameworks/.. in the previous request.
