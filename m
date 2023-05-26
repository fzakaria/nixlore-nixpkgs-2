From: "mholt" <mholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Fri, 26 May 2023 04:03:42 +0000
Message-ID: <222354.c1563781477@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1563781477
X-GitHub-Login: mholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy So, hear me out, I have an idea:

Create a `caddy nix-file-server` command. Plugins [can register subcommands](https://github.com/caddyserver/caddy/blob/master/modules/caddyhttp/fileserver/command.go) -- this is how the `file_server` handler has its own subcommand, for example.

You could do the same thing as `caddy file-server` -- but instead of [building a config with just `file_server`](https://github.com/caddyserver/caddy/blob/9cde71552576dcc724eff38dee42879c927b72ec/modules/caddyhttp/fileserver/command.go#L82-L89), have it add in any other HTTP handlers you need. So add in your nix-specific handler. :)

Maybe a `caddy nix-file-server` subcommand or similar.
