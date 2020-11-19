From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services/loki: Loki: Cannot connect to Loki. Unexpected error
Date: Thu, 19 Nov 2020 11:15:06 +0000
Message-ID: <104257.c730303271@nixpkgs.nixlore.dev>
In-Reply-To: <104257@nixpkgs.nixlore.dev>
References: <104257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104257#issuecomment-730303271
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks a ton!

The caddy proxying was just to enable grafana to be accessed from the outside. I didn't want to have loki available at all from the outside. Your ldap setup is very nice though! I'll definitely go that way once I have several machines.

Thanks for the promtail reference, I didn't know about it. At the moment I am considering vector just because it can filter the logs directly (removing labels...) and send a copy to S3 for backup.

My problem was fixed by adding `localhost:3100` instead of `http://127.0.0.1:3100`. I guess port `3100` needs to be open for `127.0.0.1` to work.
