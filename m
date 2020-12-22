From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: init at 0.5.1
Date: Tue, 22 Dec 2020 23:38:58 +0000
Message-ID: <107302.r557422609@nixpkgs.nixlore.dev>
In-Reply-To: <107302@nixpkgs.nixlore.dev>
References: <107302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107302#pullrequestreview-557422609
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice approach :+1:

One caveat of this over something like `withPlugins` is that you'll have to rebuild all of docker when you ask for buildx support, rather than just the wrapper. But if there's no way to specify the plugin dirs at runtime, I guess this is unfortunately unavoidable.

An alternative interface for the override could be to accept a list of plugins to add to the search path, but if buildx is the only plugin we need to care about right now, then a simple boolean toggle is probably more straightforward.
