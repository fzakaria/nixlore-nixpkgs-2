From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Sun, 24 Oct 2021 14:15:14 +0000
Message-ID: <141189.rc735125257@nixpkgs.nixlore.dev>
In-Reply-To: <141189.patch.03857732e941@nixpkgs.nixlore.dev>
References: <141189@nixpkgs.nixlore.dev> <141189.patch.03857732e941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141189#discussion_r735125257
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-appservice-irc.nix b/nixos/tests/matrix-appservice-irc.nix
> @@ -85,52 +85,74 @@ import ./make-test-python.nix ({ pkgs, ... }:
> [...]
> +                    )))
> +                irc.send(b"PRIVMSG #test :hi from irc \r\n")
> +
> +                print("Waiting for irc message...")
> +                while True:
> +                    buf = irc.recv(10000)
> +                    if b"hi from matrix" in buf:
> +                        print("emrd")

?
