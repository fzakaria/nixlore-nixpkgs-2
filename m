From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/boot: fix after aa0f27abb06ca66a1dc99493ada65e2bbd6000c9
Date: Sun, 03 Apr 2022 18:04:47 +0000
Message-ID: <167048.c1086919399@nixpkgs.nixlore.dev>
In-Reply-To: <167048@nixpkgs.nixlore.dev>
References: <167048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167048#issuecomment-1086919399
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: discussed (on Matrix) running systemd-tmpfiles in stage2-init with dasJ. It's technically doable via an incantation like

```$systemConfig/sw/bin/systemd-tmpfiles --create --boot $systemConfig/etc/tmpfiles.d/*```

and does fix the test, but causes [errors](https://gist.github.com/lukegb/9a8de42ffd74b9f0b3c3c5b060081bb6) to be spammed into the log which don't look _great_.

Introducing the notion of "stage2-init tmpfiles" so we can select only the rules we absolutely need is probably bad too, and maybe only marginally better than having some mkdir here, so... eh.
