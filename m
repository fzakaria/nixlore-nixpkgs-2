From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texinfo: texinfoInteractive t/malformed-split.sh hangs
Date: Thu, 07 Jan 2021 18:55:37 +0000
Message-ID: <108675.c756311777@nixpkgs.nixlore.dev>
In-Reply-To: <108675@nixpkgs.nixlore.dev>
References: <108675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108675#issuecomment-756311777
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding `--option sandbox yes` doesn't change the behaviour.

bisecting shows the problem started since the upgrade of busybox from 1.31.1 to 1.32.0 in 565c6a2a572c4e06ddb986a80dcd85b02d360bbf . Indeed https://busybox.net/?var=a mentions 1.32.1 fixes a deadlock issue, and indeed upgrading busybox fixes the problem for me \o/. Will PR.
