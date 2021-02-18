From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddy: import Error during parsing: File to import not found
Date: Thu, 18 Feb 2021 14:37:51 +0000
Message-ID: <113534.c781387945@nixpkgs.nixlore.dev>
In-Reply-To: <113534@nixpkgs.nixlore.dev>
References: <113534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113534#issuecomment-781387945
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien Hi, module maintainer here. I was the person who made the original PR for adapting `Caddyfile`s for Caddy 2, and I had no idea about the `import` directive at the time.

The motivation was to generate TLS settings from the module options and merge them with JSON-ified `Caddyfile`. Please use `builtins.readFile` as @aanderse suggested for now, and I'll see how I can make this easier in the future.
