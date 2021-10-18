From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-daemon systemd unit security
Date: Mon, 18 Oct 2021 04:26:08 +0000
Message-ID: <141991.c945353592@nixpkgs.nixlore.dev>
In-Reply-To: <141991@nixpkgs.nixlore.dev>
References: <141991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141991#issuecomment-945353592
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, nix-daemon is a single point of failure for all deployed instances, drawing a perimeter is a wise action. I believe its better to start hardening mostly used services.

What is the threat model here? The report doesn't even seem to care to distinguish protect-the-service and protect-against-the service, and a significant compromise of Nix daemon is a game over because of store access. Even if we fool naïve audit by tricks, Nix daemon can alter the installed glibc package. And data leaks from daemon do not mean that much as long as paths built are world-readable. Nix daemon launches things that should indeed be sandboxed (builds), but it sandboxes them itself.
