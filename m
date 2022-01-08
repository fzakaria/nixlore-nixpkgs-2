From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Omit `--adapter` from invocations if `null` supplied
Date: Sat, 08 Jan 2022 22:17:03 +0000
Message-ID: <153147.c1008163858@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147#issuecomment-1008163858
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally had a chance to have a closer look at @aanderse's commit, thanks for adding `null` support. My only suggestion would be to write to a file basename other than `Caddyfile` when accepting `config`, and making the `caddy fmt` conditional on `adapter` being set to `caddyfile`; as right now `adapter = null` plus `config` is needlessly restricted to supplying Caddyfile syntax. I'll try and figure that out now.
