From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init
Date: Mon, 07 Aug 2023 22:51:41 +0000
Message-ID: <246842.c1668674204@nixpkgs.nixlore.dev>
In-Reply-To: <246842@nixpkgs.nixlore.dev>
References: <246842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246842#issuecomment-1668674204
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would have been nice if you had posted a comment in the other PRs so that everyone there would have gotten a notification. The only way I noticed this PR is that I rebuilt my system and the options introduced by this PR collided with the ones that I defined.

I think you made a small mistake by defining `appservicePort`. If a user changes the port by setting `appservice.port`, then `appservice.address` will still contain `http://localhost:29318`. I don't know what happens with this discrepancy but I think this should not happen. And it did not happen in a previous commit in this PR.
