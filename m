From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sat, 09 Dec 2023 18:16:43 +0000
Message-ID: <237838.c1848604978@nixpkgs.nixlore.dev>
In-Reply-To: <237838@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#issuecomment-1848604978
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I do stand by my earlier review.

FWIW also after having read https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1704302530 I'm tempted to agree.

I believe a first step may be to record the current state of postgres (just like it's done for users in `/var/lib/nixos`) and then (as a second step) check whether a newer postgres is about to be deployed.

We may want to make this behavior optional though because it's possibly also fair to prefer starting over freshly.

Later on we could add more "fields" to that state file to implement actually declarative users, databases etc..

That's just a very simple sketch, though.

But perhaps this should be part of a more generalized effort to do data migrations in NixOS, @RaitoBezarius may know more about that.
