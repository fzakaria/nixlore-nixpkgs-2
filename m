From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 11:40:55 +0000
Message-ID: <95854.rc479758956@nixpkgs.nixlore.dev>
In-Reply-To: <95854.rc479757151@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.rc479757151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r479758956
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-appservice-irc.nix b/nixos/tests/matrix-appservice-irc.nix
> @@ -0,0 +1,155 @@
> [...]
> +            i_sock.send(b"USER bob bob bob :bob\n")
> +            i_sock.send(b"NICK bob\n")
> +
> +            m_room = m_client.join_room("#irc_#test:homeserver")
> +            i_sock.send(b"JOIN #test\n")
> +
> +            # plenty of time for the joins to happen
> +            sleep(10)

I don't think it's that simple. In both directions, not only does my client have to join, but the bridged user *also* has to join, to be able to see the coming message.

If we had one user wait for the other's bridge-user, it'd be a complex matrix of racey possiblities.
