From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: config is seemingly garbage-collected
Date: Fri, 12 Jan 2024 20:07:52 +0000
Message-ID: <169733.c1889887651@nixpkgs.nixlore.dev>
In-Reply-To: <169733@nixpkgs.nixlore.dev>
References: <169733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169733#issuecomment-1889887651
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible that such deployments don't get logged?

Actually not: this is done in `switch-to-configuration` directly.

> With the -u nextcloud-setup logs the December 7th invocation does a whole upgrade run and ultimately says that it deactivated successfully.

And from when is your currently activated configuration (you should be able to find that out by checking the file ages in `/nix/var/nix/profiles` for `system*`).

I kinda regret that we don't have a `-v` added to `ln`, then it'd be easier to spot if everything went well here.

That said, I'm rather convinced that this is the only explanation that makes sense.
