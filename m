From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/docker: wait for docker service
Date: Fri, 15 Jan 2021 13:15:29 +0000
Message-ID: <109418.c760935552@nixpkgs.nixlore.dev>
In-Reply-To: <109418@nixpkgs.nixlore.dev>
References: <109418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109418#issuecomment-760935552
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this change is a solution to the real problem. We should be able to rely on socket activation, making the system more robust.

The hanging behavior was probably caused by this change https://github.com/NixOS/nixpkgs/pull/108960#pullrequestreview-569152521 replacing systemd's socket by docker's own socket.

1. systemd creates sockets
2. test runs `docker` client, which waits for its connection to be accepted
3. docker starts and replaces the socket
4. client waits infinitely for the original socket and can't use docker's new socket
