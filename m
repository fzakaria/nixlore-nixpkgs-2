From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscaled: running out of file descriptors on NixOS
Date: Wed, 22 Jun 2022 20:42:28 +0000
Message-ID: <177511.c1163581141@nixpkgs.nixlore.dev>
In-Reply-To: <177511@nixpkgs.nixlore.dev>
References: <177511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177511#issuecomment-1163581141
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the first command would allow us to be sure tailscaled is causing the issue and not something else.

If it is tailscaled, my thinking is that its caused by a socket leak on UDP DNS forwarding that was fixed here: https://github.com/tailscale/tailscale/pull/4690

Can you update to 1.26? If that hypothesis is correct, the issue should go away.
