From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Mon, 04 Oct 2021 08:09:55 +0000
Message-ID: <139174.c933247192@nixpkgs.nixlore.dev>
In-Reply-To: <139174@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#issuecomment-933247192
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered some more things and added some fixes https://github.com/happysalada/nixpkgs/commit/9a9f3ae006f6fe0d5724eb186250185911db327d
- Rather than run a file deeply nested in subtrees in lemmy-ui, I've gone ahead and made it a little flatter. Everything is under /dist . I kept the name /dist otherwise the node-static server is unhappy. I've had to change working directory.
- There is an environment variable to set the host and port for the ui, I've gone ahead and added that.

There are a couple endpoints used that are still not working. websockets and the like. Next step is to define the correct reverse proxy rules
https://github.com/LemmyNet/lemmy/blob/main/docker/dev/nginx.conf
one step closer, but still not there.
