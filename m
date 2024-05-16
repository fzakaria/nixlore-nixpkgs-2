From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Thu, 16 May 2024 08:24:45 +0000
Message-ID: <259275.c2114451120@nixpkgs.nixlore.dev>
In-Reply-To: <259275@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#issuecomment-2114451120
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `frankenphp` is already packaged, though. The PR is more than enough for most `Caddy` plugins; `frankenphp` is a bit more than a normal plugin, and acts as its own server, even though it's technically built atop `Caddy`.

Yes, but like that it would require you to basically have two caddys running, and you won't be able to add extensions to one of them.

In any case my point was that plugins with C deps need to be looked more into, as there is quite a bit of them.
After looking into it I couldn't find at a glance another plugin that would break, so it isn't really important.

It actually seems that `go mod vendor` works in most of the cases, I've tried to build https://github.com/mliezun/caddy-snake and it works. The problem occurs only when there is C code in the subdirectories, as per https://github.com/golang/go/issues/26366, when you move C code to the root dir it works, frankenphp could just be "fixed" then. C-Thread-Pool code that frankenphp vendors can be found in a separate repo too, I was able to build frankenphp with it.
