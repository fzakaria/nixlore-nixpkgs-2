From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Sat, 17 Jun 2023 15:00:09 +0000
Message-ID: <237544.c1595780167@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1595780167
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading the doc one more time, you are right I believe.
The requires here doesn't solve the original problem. If it happened while `After` was there, then the error should happen with `Requires` as well.

While semantically correct (gitea will not work without a functioning postgres), it can add some complexity for people doing manual stops.
(the systemd docs, mention that restart should be covered
| Besides, with or without specifying After=, this unit will be stopped (or restarted) if one of the other units is explicitly stopped (or restarted).
)

I'm happy with removing this.

Thanks again for taking the time to discuss this issue!
