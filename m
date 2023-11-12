From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: streamLayeredImage fail with tar creation error in GitHub Action
Date: Sun, 12 Nov 2023 18:51:15 +0000
Message-ID: <251995.c1807209403@nixpkgs.nixlore.dev>
In-Reply-To: <251995@nixpkgs.nixlore.dev>
References: <251995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251995#issuecomment-1807209403
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very interesting. Thank you for the pointers. A crashing fakeroot seems like a good issue to be raise to the coreutils maintainers. I'm not sure how others feel about the current broken state of docker-tools as soon as `enableFakechroot` is switched on. The images that I create rely on `/tmp` being in place and therefore the current behavior disrupts all my images. If `proot` can't be adjusted then let's concentrate on getting `fakeroot` to work properly. Recently, coreutils 9.4 has been released. Maybe this release addresses the issue and we can safely switch back to fakeroot?
