From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 4.6.2 -> 4.6.3
Date: Sun, 19 Feb 2023 13:59:49 +0000
Message-ID: <216598.c1435996824@nixpkgs.nixlore.dev>
In-Reply-To: <216598@nixpkgs.nixlore.dev>
References: <216598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216598#issuecomment-1435996824
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check your environment variables, namely `$LD_LIBRARY_PATH`, as well as whether `telegram-desktop` and libraries in `/run/opengl-driver` (or maybe also nss modules?) are linked to the same `libstdc++.so.6`. NixOS unstable recently moved to use gcc12 by default, which can cause a mismatch as such, and we haven't got a way to get rid of this kind of impurities. As of now, you may try https://github.com/guibou/nixGL as a temporary workaround.
