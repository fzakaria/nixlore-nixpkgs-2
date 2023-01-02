From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Mon, 02 Jan 2023 19:29:14 +0000
Message-ID: <206951.c1369164286@nixpkgs.nixlore.dev>
In-Reply-To: <206951@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#issuecomment-1369164286
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NiklasGollenstede: It turns out that an unprivileged `qemu` process attempting to bind a privileged port can bind to an host address of `0.0.0.0` but not `127.0.0.1`, which is pretty cursed:

https://developer.apple.com/forums/thread/674179

The good news is that you don't actually need to open up the firewall, so I put up a PR to document that: https://github.com/NixOS/nixpkgs/pull/208792
