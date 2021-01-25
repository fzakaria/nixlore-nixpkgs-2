From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.uwsgi not creating runDir directory
Date: Mon, 25 Jan 2021 07:20:46 +0000
Message-ID: <110691.c766605305@nixpkgs.nixlore.dev>
In-Reply-To: <110691@nixpkgs.nixlore.dev>
References: <110691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110691#issuecomment-766605305
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why it was removed..? It seems it was exactly what I'd hope for. Or maybe set the directory permissions as chmod 775 ${cfg.runDir} too. But I suppose there has been some reason to remove it?

I removed it because the service is now running as an underpriviliged user: `preStart` can't be used to set up the directory (technically there's [PermissionsStartOnly](https://github.com/NixOS/nixpkgs/issues/53852) but it's deprecated). I must have missed the `cfg.runDir != "/run/uwsgi"` condition: I would just remove it and let it always manage the directory.
Does this sounds good for you?
