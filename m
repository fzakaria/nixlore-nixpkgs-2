From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Tue, 13 Jun 2023 12:50:11 +0000
Message-ID: <237544.c1589250576@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1589250576
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, after having a look, you are right that requires doesn't do what I expected it to do. So that won't fix the original problem of gitea crashing on a postgres restart unfortunately. How about we add a sleep timer in the ExecStartPre to make sure gitea starts after postgres is fully operational. I don't love the idea, but it's better than a hard crash.

let me try to understand your argument about the problem of requires here. You are saying that if you stop postgres for maintenance, then you don't necessarily want to stop gitea ? Or that when you restart postgres, you don't necessarily want to restart gitea (if you stopped gitea in the first place, you don't want it to restart when restarting postgres.). How about using wants in the second case then ? (which seems to be the systemd recommendation for a more robust system).
https://www.freedesktop.org/software/systemd/man/systemd.unit.html#Wants=
