From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.adv_cmds: darwin.adv_cmds
Date: Wed, 25 Aug 2021 19:47:01 +0000
Message-ID: <103172.c905823979@nixpkgs.nixlore.dev>
In-Reply-To: <103172@nixpkgs.nixlore.dev>
References: <103172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103172#issuecomment-905823979
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still run into this. Interestingly, I run into this after applying a probably unrelated patch (https://github.com/NixOS/nixpkgs/pull/135619) and then building stuff.

My assumption is that the “official” builders that fill the nix cache are somehow configured differently and the build succeeds, and then most people get the result from the nix cache. But building in the Github Action runner environment is somehow different and the `setrlimit` call fails there.
