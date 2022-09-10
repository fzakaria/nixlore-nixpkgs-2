From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sickgear: 0.25.35 -> 0.25.40, patch & optional dependencies
Date: Sat, 10 Sep 2022 18:25:24 +0000
Message-ID: <187983.rc967687236@nixpkgs.nixlore.dev>
In-Reply-To: <187983.patch.d294d2a6fd46@nixpkgs.nixlore.dev>
References: <187983@nixpkgs.nixlore.dev> <187983.patch.d294d2a6fd46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187983#discussion_r967687236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sickbeard/patches/override-python-version-check.patch b/pkgs/servers/sickbeard/patches/override-python-version-check.patch
> @@ -0,0 +1,28 @@
> [...]
> +             ((3, 9, 0), (3, 9, 2)), ((3, 9, 4), (3, 9, 13)),
> +             ((3, 10, 0), (3, 10, 5))]  # inclusive version ranges
> + if not any(list(map(lambda v: v[0] <= sys.version_info[:3] <= v[1], versions))) and not int(os.environ.get('PYT', 0)):
> +-    print('Python %s.%s.%s detected.' % sys.version_info[:3])
> +-    print('Sorry, SickGear requires a Python version %s' % ', '.join(map(
> +-        lambda r: '%s - %s' % tuple(map(lambda v: str(v).replace(',', '.')[1:-1], r)), versions)))
> +-    sys.exit(1)
> ++    print('Unsupported Python version: %s.%s.%s' % sys.version_info[:3])

We might as well drop this entirely since it will probably be not looked at in the log.
