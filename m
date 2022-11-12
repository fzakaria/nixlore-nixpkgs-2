From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: clicking on links does not open a browser
Date: Sat, 12 Nov 2022 16:32:39 +0000
Message-ID: <200833.c1312521941@nixpkgs.nixlore.dev>
In-Reply-To: <200833@nixpkgs.nixlore.dev>
References: <200833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200833#issuecomment-1312521941
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`joplin-desktop` uses `appimage.wrapType2`, which is built on `buildFHSUserEnv`, so I guess https://github.com/NixOS/nixpkgs/issues/160923 is relevant.

I ran joplin with strace and see that it uses `xdg-open`, which eventually invokes `/run/current-system/sw/bin/firefox` correctly, but firefox fails to start/open the link.
