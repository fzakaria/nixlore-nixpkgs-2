From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Wed, 15 May 2024 20:47:32 +0000
Message-ID: <259275.c2113429949@nixpkgs.nixlore.dev>
In-Reply-To: <259275@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#issuecomment-2113429949
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that both this PR and approach with xcaddy use `go mod vendor`, with means that you can't use them to build something like `frankenphp`, as it requires C libs that are removed upon vendoring, `buildGoModule` already has `proxyVendor = true;` to handle such cases, as I see you would require to implement that logic here too, which isn't very nice.
