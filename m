From: "piperswe" <piperswe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 3.5.3 -> 4.0.2
Date: Tue, 15 Nov 2022 01:16:07 +0000
Message-ID: <199869.c1314624604@nixpkgs.nixlore.dev>
In-Reply-To: <199869@nixpkgs.nixlore.dev>
References: <199869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199869#issuecomment-1314624604
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to add a variable `SKIP_POST_DEPLOYMENT_MIGRATIONS=true` to `mastodon-init-db` service?

I think that's only required for zero-downtime deploys (you do the pre-deployment migrations with that environment variable, then unset it and do the post-deployment migrations after deploying the new code), but since it looks like NixOS doesn't do a zero-downtime deployment (instead it shuts down the service, runs the initialization services incl. migration, then starts the service once that's finished) we can probably just do a regular `rails db:migrate`.
