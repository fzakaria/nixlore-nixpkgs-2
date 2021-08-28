From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error: ipfs repo needs migration
Date: Sat, 28 Aug 2021 02:58:45 +0000
Message-ID: <113343.c907556631@nixpkgs.nixlore.dev>
In-Reply-To: <113343@nixpkgs.nixlore.dev>
References: <113343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113343#issuecomment-907556631
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, on postgresql migrations are always handled by applications themselves. Each application defines it's own ExecPreStart to run it's own migration.

I was thinking that we could have a separate one-shot systemd job, and an option to run migrations automatically. If the automated migrations option is checked, then ipfs service would `want` the migration job, and if it's not checked, then the user can run manually that job. I'm having a look at running IPFS at the moment. I've got a [PR with one small fix open](https://github.com/NixOS/nixpkgs/pull/135850) in case anyone is interested.
