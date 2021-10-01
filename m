From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The interface of the Dokuwiki module has been updated without providing any migration hints
Date: Fri, 01 Oct 2021 13:30:23 +0000
Message-ID: <139853.c932230269@nixpkgs.nixlore.dev>
In-Reply-To: <139853@nixpkgs.nixlore.dev>
References: <139853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139853#issuecomment-932230269
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy pasting the second issue we identified in #140060 here.

---------------------------------------

Another issue we'll have is that we removed the Nginx-specific configuration override option from this module.

In my use case, this module's generic Nginx conf won't be good enough. I need to redirect the acme endpoint (.well-known/acme-challenge) to the appropriate acme dir. The previous API was allowing me to do that directly through the `dokuwiki.$hostname.nginx` option. The extra config was injected when the new virtual host was created from within that module.

I injected that through my top-level nginx config, but to do that, I had to:

1. Read through the module.
2. Understand how the nginx virtualhost was created.
3. Predict the virtualhost name and override the generic definition.

We should try to come up with a helpful warning for that too.
