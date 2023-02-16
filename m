From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.shiboken6, python3.pkgs.pyside6: init at 6.4.2
Date: Thu, 16 Feb 2023 19:49:34 +0000
Message-ID: <216651.rc1108952684@nixpkgs.nixlore.dev>
In-Reply-To: <216651.patch.7e7933867cd7@nixpkgs.nixlore.dev>
References: <216651@nixpkgs.nixlore.dev> <216651.patch.7e7933867cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216651#discussion_r1108952684
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6/0002-fix-include-qt-headers.patch b/pkgs/development/python-modules/shiboken6/0002-fix-include-qt-headers.patch
> @@ -0,0 +1,80 @@
> [...]
> ++                // add using -isystem
> ++                headerPaths.append(h);
> ++            } else {
> ++                if (isNixDebug)
> ++                    qDebug() << "shiboken compilersupport.cpp: found qt header: " << h.path;
> ++                headerPaths.append({h.path, HeaderType::Standard});
> ++            }
> ++        }

probably need to generalize this, shiboken6 is breaking cutter build

branch [cutter-unstable-2023-02-15](https://github.com/milahu/nixpkgs/tree/cutter-unstable-2023-02-15)

build log [iv0d5dv65zasr2r8d33nlhn9j4yf4hsm-cutter-2.1.2-unstable-2023-02-15.drv.log.gz](https://github.com/NixOS/nixpkgs/files/10760095/iv0d5dv65zasr2r8d33nlhn9j4yf4hsm-cutter-2.1.2-unstable-2023-02-15.drv.log.gz)

not fixed by https://github.com/rizinorg/cutter/issues/2942#issuecomment-1433577248
