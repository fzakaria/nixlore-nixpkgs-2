From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 11:42:32 +0000
Message-ID: <95854.rc479759110@nixpkgs.nixlore.dev>
In-Reply-To: <95854.rc479757151@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.rc479757151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r479759110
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

A maybe-nicer alternative though: spawn two threads each sending a message once per second to the respective server. Even if the first few are missed, it doesn't matter, eventually the right one will come through.
