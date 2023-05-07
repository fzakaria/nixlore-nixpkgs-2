From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Sun, 07 May 2023 17:09:53 +0000
Message-ID: <218020.c1537495912@nixpkgs.nixlore.dev>
In-Reply-To: <218020@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#issuecomment-1537495912
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just loaded my gitea which I open almost every day and none of the assets where cached

You should look into why your browser isn't caching those static assets.
Because mine does. You might have to fix your nginx config or whatever you are using.

> and a x8 compression ratio (eg for the index.css stylesheet from ~880 kb to 100kb) is nothing to laugh at.

Sure. But they get cached.
Also, Gitea might add serving pre-compressed upstream.
See go-gitea/gitea#17352 and go-gitea/gitea#22887.
Funnily enough, I've had the same idea when I worked on #226974, unaware of that PR.

There is also go-gitea/gitea#20918.

Diverging from upstream will render things redundant or even break such future updates.
And this PR here is missing a VM test.

> > I am also not keen of the idea of adding nginx/caddy/whatever options to every nixos service in nixpkgs in general.
> 
> If more config is required than just proxying a port then there should be an option for the most common usecases for nginx.

Which isn't the case for Gitea.

---

I stand what I said. IMHO, this isn't worth the added complexity and additional maintenance burden.
Guess we just have to agree to disagree on that. Which is perfectly fine.
Just because I don't approve this PR, does not mean this PR can't be merged. It's just one approval less.
But it also won't prevent me from being vocal about my concerns.
