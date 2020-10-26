From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xkeyboard-config: 2.27 -> 2.31
Date: Mon, 26 Oct 2020 07:37:39 +0000
Message-ID: <101695.c716368280@nixpkgs.nixlore.dev>
In-Reply-To: <101695@nixpkgs.nixlore.dev>
References: <101695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101695#issuecomment-716368280
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would you be interested in adding the manpage while you are at it ? it s a longstanding isusue https://github.com/freedesktop/xkeyboard-config/tree/master/man

I looked into that and I found that there's nothing wrong with this derivation in itself. there's a share/man in the output and if you have it directly into your environment, it shows in man. The reason it doesn't show it when used normally is that it isn't spliced in system-path, rather setxkbmap contains a [manual symlink to the xkb data](https://github.com/NixOS/nixpkgs/blob/c778945806b44d46ec16bc4302e7e7163e6bab97/pkgs/servers/x11/xorg/overrides.nix#L325). I'll look into it further though.
