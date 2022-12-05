From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mastodon: seperate localDomain from hosting and add webDomain cfg
Date: Mon, 05 Dec 2022 18:19:03 +0000
Message-ID: <200682.c1337895982@nixpkgs.nixlore.dev>
In-Reply-To: <200682@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682#issuecomment-1337895982
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably take care of setting up the 301 redirection ourselves if `configureNginx` is enabled and `localDomain != webDomain`. This assumes the web domain and local domain are on the same machine, which is probably a common enough setup? We could also make it conditional on an additional `configureNginxRedirections` option.

This hasn't been implemented yet, right? I'm unsure how I feel about this. Imo this more belongs into the Mastodon wiki, as the assumption that both domains are served from the same host is not checkable at evaluation time and `configureNginxRedirections` would add complexity with comparatively little benefits.

I'm just hesitant to grow the scope of the module too much, especially when it comes to new user facing knobs, that need to be tested and maintained in the future.
