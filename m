From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd confinement does not work well with UMask=0077 + non-root user
Date: Sat, 27 Nov 2021 23:34:35 +0000
Message-ID: <147599.c980806060@nixpkgs.nixlore.dev>
In-Reply-To: <147599@nixpkgs.nixlore.dev>
References: <147599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147599#issuecomment-980806060
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aszlig this actually works!

Thanks for testing... now we just need to find a way that is less ugly than this X-D

> @martinetd, that's the reason why I'm usually relaxing UMask to 066 in the services I maintain using bind mounting

If that's working for that service in question, that's also an option.

In this case however, we need to be as generic as possible and the less options we need to override, the better.

For example if we `mkDefault` a certain umask and the services actually uses a different one, we'll get the same behaviour as described here, if we `mkForce` (or override with anything below 100) the author of the service would be equally confused since the umask setting had no effect.
