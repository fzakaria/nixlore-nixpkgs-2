From: "mbey-mw" <mbey-mw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add systemd-tmpfiles exclusion of temporary directories
Date: Thu, 28 Sep 2023 13:08:43 +0000
Message-ID: <257828.c1739131449@nixpkgs.nixlore.dev>
In-Reply-To: <257828@nixpkgs.nixlore.dev>
References: <257828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257828#issuecomment-1739131449
X-GitHub-Login: mbey-mw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does that even happen? I've never seen this before.

Nginx is used as a proxy and sits there not used for more than 10 days. After that period the nginx_client_body directory is deleted and nginx is unable to store client bodies. Strange use case, but this just happened.

See #257812

For testing we set a very short cleanup period of 2 minutes for /tmp and could reproduce the effect.
