From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Sun, 24 Oct 2021 14:14:52 +0000
Message-ID: <141189.rc735125204@nixpkgs.nixlore.dev>
In-Reply-To: <141189.patch.03857732e941@nixpkgs.nixlore.dev>
References: <141189@nixpkgs.nixlore.dev> <141189.patch.03857732e941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141189#discussion_r735125204
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-appservice-irc.nix b/nixos/tests/matrix-appservice-irc.nix
> @@ -85,52 +85,74 @@ import ./make-test-python.nix ({ pkgs, ... }:
> [...]
> +                irc = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
> +                irc.connect(("ircd", 6667))
> +                irc.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
> +                irc.send(b"USER bob bob bob :bob\n")
> +                irc.send(b"NICK bob\n")
> +
> +                tmp = await matrix.join("#irc_#test:homeserver")
> +                print("jfsk " + str(tmp))

I am not against keeping the debug prints but perhaps give them better strings?

Also print in python supports multiple arguments. You don't have to concat the strings here, You don't even have to convert `tmp` (what is it?) to a str here.
