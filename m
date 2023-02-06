From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "wayland: mark as broken on darwin"
Date: Mon, 06 Feb 2023 08:02:37 +0000
Message-ID: <214828.c1418660135@nixpkgs.nixlore.dev>
In-Reply-To: <214828@nixpkgs.nixlore.dev>
References: <214828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214828#issuecomment-1418660135
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strong objection. The compiled Wayland package contains only stub files:

```bash
$ find result/
result/
result//share
result//share/wayland
result//share/wayland/wayland.dtd
result//share/wayland/wayland.xml
result//share/wayland/wayland-scanner.mk
```

which means that almost all packages previously marked as broken transitively by Wayland are now throwing an error on Hydra complaining about ~the absence of `wayland-scanner` or~ any libraries, if one ever run an nixpkgs-review on this PR.

So I'm going to post another PR in a few hours to reject this one. You are welcome to disagree with me in that PR.

Besides, this PR left three hours for review, and that's from 11pm to 2am for me.
