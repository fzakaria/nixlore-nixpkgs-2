From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Thu, 15 Jun 2023 11:00:55 +0000
Message-ID: <236295.c1592831685@nixpkgs.nixlore.dev>
In-Reply-To: <236295@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#issuecomment-1592831685
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n3oney postgres has 2 modes of connection, one through unix sockets, and one through tcp.
unix sockets are usually a bit faster and the default postgres configuration doesn't require authentication for a socket connection. So if you have default postgres settings, you know you are on the socket when you don't need to type the user name and password.
The database uri `postgres:///lemmy` should just work and connect to the socket.
