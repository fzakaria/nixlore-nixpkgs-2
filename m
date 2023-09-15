From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Fri, 15 Sep 2023 19:24:27 +0000
Message-ID: <249670.c1721738567@nixpkgs.nixlore.dev>
In-Reply-To: <249670@nixpkgs.nixlore.dev>
References: <249670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249670#issuecomment-1721738567
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marte26 After further investigation, I've found the source of the issue. qtwebengine requires pipewire libraries at runtime in order to use pipewire with webrtc. I've created a patch that adds it to LD_LIBRARY_PATH, and that fixes the issue- sort of.
[patch.txt](https://github.com/NixOS/nixpkgs/files/12623153/patch.txt)
This causes a segfault instead when you try to screenshare. I believe this is because qt5's qtwebengine uses pipewire 0.2 which isn't compatible with the pipewire .3 installed on most systems. However, not entirely sure if this is the case
