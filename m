From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Evolution with plugins
Date: Mon, 31 Aug 2020 16:53:40 +0000
Message-ID: <92775.c683901388@nixpkgs.nixlore.dev>
In-Reply-To: <92775@nixpkgs.nixlore.dev>
References: <92775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92775#issuecomment-683901388
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I got it to work by also changing the module as well 92eda380bb3a61fe66ffd924ba84b708849c0fad . It's very hacky, I think the API of the module must be changed.

But you have to be very careful to not have anything depending on an old version of evolution-data-server in the system (I had installed gnome-calendar with home-manager) otherwise for a reason I cannot fathom, dbus starts the old (unwrapped) version of the evolution-data-server helpers.

So if it does not work for you, check with htop and lsof that the right helpers are launched.
