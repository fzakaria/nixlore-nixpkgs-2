From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 22 Sep 2022 16:32:09 +0000
Message-ID: <192285.c1255274192@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1255274192
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I could adjust mix.exs automatically to correspond to the tagged version number. I tried that successfully for 3.2.
> 
> That could work for now, but maybe someone should talk to upstream about matching the version in mix.exs to the tag name for future releases.
> 
> While there are also tagged versions with version numbers, the actual stable releases with changelogs etc. are named after by the month they were released in: https://meta.akkoma.dev/c/releases/7

It looks to me that the stable tags just point to the commit that merges the release from the `develop` branch into the `stable` branch. So `stable-202209` essentially points to the same code as `v3.2.0`. In that sense the versions already match the tag names.

> > Installing a frontend can be done with pleroma_ctl, but the RELEASE_COOKIE environment variable has to be set manually.
> 
> Well, yeah, that works. But it is not really great that the user has to set up the state to get a usable setup.

This problem might be difficult to solve without adding a new module for Akkoma.

Such a module could allow the user to specify the frontends, defaulting to `pleroma-fe` and `admin-fe` as built from the store.
