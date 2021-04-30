From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Fri, 30 Apr 2021 18:05:35 +0000
Message-ID: <120010.c830268578@nixpkgs.nixlore.dev>
In-Reply-To: <120010@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#issuecomment-830268578
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how I'll be able to make privileged ports accessible to non-root users, as that would require making the `sozu` user controlling the server unprivileged, if I'm not mistaken. Having it unprivileged makes it unable to create the `/run` directory, and I'm unsure as to how to create it if not in `systemd.services.sozu.preStart`.
Edit: Disregard - got it working using `RuntimeDirectory`, with the help of NobbZ on Discord!
