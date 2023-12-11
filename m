From: "ryansouza" <ryansouza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minecraft-server: let server shutdown cleanly
Date: Mon, 11 Dec 2023 19:58:13 +0000
Message-ID: <182149.c1850789816@nixpkgs.nixlore.dev>
In-Reply-To: <182149@nixpkgs.nixlore.dev>
References: <182149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182149#issuecomment-1850789816
X-GitHub-Login: ryansouza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m seeing this not automatically restart the server when it goes down, I think because the socket config makes it a socket-activated service? Systemd seems to make no attempt to restart it, presumably waiting for something to come in on the fifo before activating the service. I’m thinking of trying to remove the systemd socket and ise systemd tmpfiles to manage the fifo, see if that works 🤔
