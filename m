From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jujutsu: init at 0.3.1
Date: Tue, 22 Feb 2022 20:27:31 +0000
Message-ID: <161421.c1048183919@nixpkgs.nixlore.dev>
In-Reply-To: <161421@nixpkgs.nixlore.dev>
References: <161421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161421#issuecomment-1048183919
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. My first instinct is "should we have a recommendation about packaging unstable stuff in nixpkgs that is already available via Nix in the repo", since `jj` added a flake.nix natively.

Otherwise, this looks mostly fine - I think you can simplify it though -- I don't really understand it fully but it seems like the Rust builder infra can handle a Cargo.lock directly instead of needing to do the whole cargoSha256 stuff. Take a look at their flake.nix. https://github.com/martinvonz/jj/blob/main/flake.nix#L43
