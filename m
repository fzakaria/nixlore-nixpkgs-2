From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use acme locations only on port 80
Date: Tue, 01 Nov 2022 22:32:15 +0000
Message-ID: <199033.c1299311663@nixpkgs.nixlore.dev>
In-Reply-To: <199033@nixpkgs.nixlore.dev>
References: <199033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199033#issuecomment-1299311663
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, unless I'm misunderstanding something, this will **break** scenarios with `forceSSL = false;` as the `acmeLocation` won't be included in any servers. An easy fix would be to keep the `acmeLocation` in the `hostListen` server if `forceSSL` is set to false.

I'm also not sure how to interpret those two sentences from the link above:

> It only accepts redirects to “http:” or “https:”, and only to ports 80 or 443.

> The HTTP-01 challenge can only be done on port 80.

Don't they contradict each other?
