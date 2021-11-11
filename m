From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: init at 1.62.0
Date: Thu, 11 Nov 2021 01:36:15 +0000
Message-ID: <145012.c965913261@nixpkgs.nixlore.dev>
In-Reply-To: <145012@nixpkgs.nixlore.dev>
References: <145012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145012#issuecomment-965913261
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting, it seems like the auth is arguably both better and worse for this build than code-server. Better in that it feels like it actually enforces it a bit, and worse in that it's harder to just throw behind an auth'd proxy.

Is that regarding the connection token? There were some notes about that token being new to 1.62, so that may end up in code-server eventually as well in some form, if they decide to use the upstream server: https://github.com/gitpod-io/openvscode-server#a-note-about-security-tokens

> Aha, seems like the instructions for usage is to run `server.sh`, which lives in here with other web-server-launcher-goodies: https://github.com/gitpod-io/openvscode-server/tree/main/resources/server

Yep, this file specifically is what gets output and is supposed to be executed: https://github.com/gitpod-io/openvscode-server/blob/main/resources/server/bin/server.sh

I'll see if I can update the derivation to run this script instead, that should minimize the chance of breakage in the future.
