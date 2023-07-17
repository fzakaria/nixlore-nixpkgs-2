From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temporal-cli: fix missing meta.platforms preventing Hydra builds
Date: Mon, 17 Jul 2023 21:44:06 +0000
Message-ID: <243518.c1638928103@nixpkgs.nixlore.dev>
In-Reply-To: <243518@nixpkgs.nixlore.dev>
References: <243518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243518#issuecomment-1638928103
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, unfortunately I’m not really sure what the problem is. Searching for some similar drvs in nixpkgs, found msmtp. It also uses `symlinkJoin` and *does* have Darwin builds on Hydra, and it’s not apparent to me what makes them different. `buildGoModule` does set `meta.platforms` by default, but it includes `platforms.darwin`… There also isn’t a aarch64-linux.temporal-cli, and not sure why either.
