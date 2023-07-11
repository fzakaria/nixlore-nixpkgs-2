From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: update configuration
Date: Tue, 11 Jul 2023 15:13:44 +0000
Message-ID: <208605.c1631014957@nixpkgs.nixlore.dev>
In-Reply-To: <208605@nixpkgs.nixlore.dev>
References: <208605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208605#issuecomment-1631014957
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke unix sockets, as @SuperSandro2000 pointed out in https://github.com/NixOS/nixpkgs/pull/208605#discussion_r1114841617.

As mentioned in #218020, there is a far better suited [server.UNIX_SOCKET_PERMISSION](https://docs.gitea.io/en-us/administration/config-cheat-sheet/#server-server) (default: 666) in gitea/forgejo itself.
The change made to `RuntimeDirectoryMode` is breaking and more importantly, completely unnecessary, given the existence of `server.UNIX_SOCKET_PERMISSION`.
 
 I opened #242863 to revert the change to `RuntimeDirectoryMode`.
