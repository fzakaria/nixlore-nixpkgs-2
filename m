From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Thu, 16 May 2024 05:29:10 +0000
Message-ID: <259275.c2114059200@nixpkgs.nixlore.dev>
In-Reply-To: <259275@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#issuecomment-2114059200
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that both this PR and approach with xcaddy use `go mod vendor`, with means that you can't use them to build something like `frankenphp`, as it requires C libs that are removed upon vendoring, `buildGoModule` already has `proxyVendor = true;` to handle such cases, as I see you would require to implement that logic here too, which isn't very nice.

`frankenphp` is already packaged, though. The PR is more than enough for most `Caddy` plugins; `frankenphp` is a bit more than a normal plugin, and acts as its own server, even though it's technically built atop `Caddy`.
