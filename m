From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 11:20:42 +0000
Message-ID: <95854.rc479756900@nixpkgs.nixlore.dev>
In-Reply-To: <95854.patch.a2ed3d9a2b4b@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.patch.a2ed3d9a2b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r479756900
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-appservice-irc.nix b/nixos/tests/matrix-appservice-irc.nix
> @@ -0,0 +1,155 @@
> [...]
> +            import socket
> +            from matrix_client.client import MatrixClient
> +            from time import sleep
> +
> +            m_client = MatrixClient("${homeserverUrl}")
> +            m_client.register_with_password(username="alice", password="foobar")
> +
> +            i_sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

KISS.

```suggestion
            irc = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
```
