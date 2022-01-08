From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Omit `--adapter` from invocations if `null` supplied
Date: Sat, 08 Jan 2022 22:48:29 +0000
Message-ID: <153147.c1008169852@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147#issuecomment-1008169852
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I'm saying that if we name the written file something else, like "caddy-config", the user then has the option of _either_
* `null` to parse `config` as JSON,
* `caddyfile` to force Caddyfile syntax evaluation.

This seems strictly better than writing out a file called `Caddyfile`, and then having both `null` and `caddyfile` settings causing `config` being parsed as Caddyfile syntax (and erroring if the user instead supplied JSON).
