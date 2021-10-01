From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: add missing option enable
Date: Fri, 01 Oct 2021 13:23:44 +0000
Message-ID: <140060.c932225126@nixpkgs.nixlore.dev>
In-Reply-To: <140060@nixpkgs.nixlore.dev>
References: <140060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140060#issuecomment-932225126
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I had a quick scan through the module.

Another issue we'll have is that we removed the Nginx-specific configuration override option from this module.

In my use case, the generic Nginx conf won't be good enough, I need to redirect the acme endpoint (`.well-known/acme-challenge`) to the appropriate acme dir. The previous API was allowing me to do that directly through the `dokuwiki` config. The extra config was injected when the new virtual host was created.

I injected that through my generic nginx config, but to do that, I had to:

1. Read through the module.
2. Understand how the nginx virtualhost was created.
3. Predict the virtualhost name and override the generic definition.
