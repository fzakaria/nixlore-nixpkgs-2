From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: ignore tailscale link when using networkd
Date: Fri, 08 Jul 2022 18:52:09 +0000
Message-ID: <178483.c1179274968@nixpkgs.nixlore.dev>
In-Reply-To: <178483@nixpkgs.nixlore.dev>
References: <178483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178483#issuecomment-1179274968
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, Tailscale really needs to be in full control of its network interface, it's not going to work right if networkd is trying to muscle in on configuration. It might have accidentally worked previously, but it's definitely not a supported config for upstream Tailscale.

As an alternative, you could create a `dummy` interface and configure DNS on that. If all you care about is DNS, search domains and nameserver configs will still apply, and won't interfere with Tailscale's operation.
